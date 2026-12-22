#!/usr/bin/env python3
# Copyright (c) 2026 Andrey Kuvshinov
# Dual-licensed under Apache-2.0 OR MIT.
"""Cross-language tier-by-tier KAT parity harness comparing Go (ohqc-oml) and C (ohqc-oml-c)."""

from __future__ import annotations

import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tempfile

C_REPO = Path(__file__).resolve().parent.parent


def _resolve_ohqc_c_repo() -> Path:
    env_dir = os.environ.get("OHQC_C_DIR")
    if env_dir:
        return Path(env_dir).resolve()
    names = ["ohqc-c"]
    derived = C_REPO.name.replace("ohqc-oml-c", "ohqc-c")
    if derived not in names:
        names.append(derived)
    for name in names:
        candidates = [
            C_REPO / f"../{name}",
            C_REPO / f"../../{name}",
            Path.home() / f"c/src/{name}",
        ]
        for cand in candidates:
            resolved = cand.resolve()
            if (resolved / "ohqc.h").exists():
                return resolved
    return (C_REPO / "../ohqc-c").resolve()


def _resolve_go_repo() -> Path:
    env_dir = os.environ.get("OHQC_OML_GO_DIR")
    if env_dir:
        return Path(env_dir).resolve()
    names = ["ohqc-oml"]
    derived = C_REPO.name.replace("ohqc-oml-c", "ohqc-oml")
    if derived not in names:
        names.append(derived)
    for name in names:
        candidates = [
            C_REPO / f"../{name}",
            C_REPO / f"../../{name}",
            C_REPO / f"../../go/src/{name}",
            C_REPO / f"../../../go/src/{name}",
            Path.home() / f"go/src/{name}",
        ]
        for cand in candidates:
            resolved = cand.resolve()
            if (resolved / "go.mod").exists():
                return resolved
    return (Path.home() / "go/src/ohqc-oml").resolve()


def _resolve_ohqc_go_repo(go_repo: Path) -> Path:
    env_dir = os.environ.get("OHQC_GO_DIR")
    if env_dir:
        return Path(env_dir).resolve()
    names = ["ohqc"]
    for derived in (
        go_repo.name.replace("ohqc-oml", "ohqc"),
        C_REPO.name.replace("ohqc-oml-c", "ohqc"),
    ):
        if derived not in names:
            names.append(derived)
    for name in names:
        candidates = [
            go_repo / f"../{name}",
            C_REPO / f"../{name}",
            C_REPO / f"../../{name}",
            C_REPO / f"../../go/src/{name}",
            C_REPO / f"../../../go/src/{name}",
            Path.home() / f"go/src/{name}",
        ]
        for cand in candidates:
            resolved = cand.resolve()
            if (resolved / "go.mod").exists():
                return resolved
    return (Path.home() / "go/src/ohqc").resolve()


OHQC_C_REPO = _resolve_ohqc_c_repo()
GO_REPO = _resolve_go_repo()
OHQC_GO_REPO = _resolve_ohqc_go_repo(GO_REPO)

GO_DUMPER_SRC = r"""package main

import (
	"bytes"
	"crypto/sha256"
	"crypto/sha3"
	"encoding/hex"
	"fmt"
	"os"

	ohqcoml "github.com/everanium/ohqc-oml"
)

func shake256Bytes(label string, outLen int) []byte {
	h := sha3.NewSHAKE256()
	_, _ = h.Write([]byte(label))
	out := make([]byte, outLen)
	_, _ = h.Read(out)
	return out
}

func printHex(label string, b []byte) {
	fmt.Printf("%s=%s\n", label, hex.EncodeToString(b))
}

func main() {
	fullMode := false
	tier := ""
	for _, arg := range os.Args[1:] {
		if arg == "--full" {
			fullMode = true
		} else if tier == "" {
			tier = arg
		}
	}
	if tier != "" {
		if tier == "purec" {
			tier = "purego"
		}
		if err := ohqcoml.SetTier(tier); err != nil {
			fmt.Fprintf(os.Stderr, "Unsupported tier: %s (%v)\n", tier, err)
			os.Exit(2)
		}
	}

	mlCount := 2
	omlCount := 2
	if fullMode {
		mlCount = 5
		omlCount = 20
	}

	for idx := 0; idx < mlCount; idx++ {
		var seed64 [64]byte
		var m32 [32]byte
		copy(seed64[:], shake256Bytes(fmt.Sprintf("OHQC-OML-KAT-MLKEM-SEED-ML-KEM-768-%d", idx), 64))
		copy(m32[:], shake256Bytes(fmt.Sprintf("OHQC-OML-KAT-MLKEM-MSG-ML-KEM-768-%d", idx), 32))
		ek := ohqcoml.MLKEM768KeyGenDerand(&seed64)
		ct, ss, err := ohqcoml.MLKEM768EncapsDerand(ek[:], &m32)
		if err != nil {
			panic(err)
		}
		ssDec, err := ohqcoml.MLKEM768DecapsSeed(&seed64, ct[:])
		if err != nil || ss != ssDec {
			panic("ML-KEM-768 DecapsSeed mismatch")
		}
		ctBad := ct
		ctBad[0] ^= 0x01
		rejSS, err := ohqcoml.MLKEM768DecapsSeed(&seed64, ctBad[:])
		if err != nil {
			panic(err)
		}
		ekSum := sha256.Sum256(ek[:])
		ctSum := sha256.Sum256(ct[:])
		printHex(fmt.Sprintf("MLKEM768_%d_EK_SHA256", idx), ekSum[:])
		printHex(fmt.Sprintf("MLKEM768_%d_CT_SHA256", idx), ctSum[:])
		printHex(fmt.Sprintf("MLKEM768_%d_SS", idx), ss[:])
		printHex(fmt.Sprintf("MLKEM768_%d_REJ_SS", idx), rejSS[:])
	}

	for idx := 0; idx < mlCount; idx++ {
		var seed64 [64]byte
		var m32 [32]byte
		copy(seed64[:], shake256Bytes(fmt.Sprintf("OHQC-OML-KAT-MLKEM-SEED-ML-KEM-1024-%d", idx), 64))
		copy(m32[:], shake256Bytes(fmt.Sprintf("OHQC-OML-KAT-MLKEM-MSG-ML-KEM-1024-%d", idx), 32))
		ek := ohqcoml.MLKEM1024KeyGenDerand(&seed64)
		ct, ss, err := ohqcoml.MLKEM1024EncapsDerand(ek[:], &m32)
		if err != nil {
			panic(err)
		}
		ssDec, err := ohqcoml.MLKEM1024DecapsSeed(&seed64, ct[:])
		if err != nil || ss != ssDec {
			panic("ML-KEM-1024 DecapsSeed mismatch")
		}
		ctBad := ct
		ctBad[0] ^= 0x01
		rejSS, err := ohqcoml.MLKEM1024DecapsSeed(&seed64, ctBad[:])
		if err != nil {
			panic(err)
		}
		ekSum := sha256.Sum256(ek[:])
		ctSum := sha256.Sum256(ct[:])
		printHex(fmt.Sprintf("MLKEM1024_%d_EK_SHA256", idx), ekSum[:])
		printHex(fmt.Sprintf("MLKEM1024_%d_CT_SHA256", idx), ctSum[:])
		printHex(fmt.Sprintf("MLKEM1024_%d_SS", idx), ss[:])
		printHex(fmt.Sprintf("MLKEM1024_%d_REJ_SS", idx), rejSS[:])
	}

	suites := []struct {
		level    int
		name     string
		ps       ohqcoml.ParamSet
		coinsLen int
		ct1Bytes int
	}{
		{1, "OHQC-OML-1", ohqcoml.OHQCOML1, ohqcoml.OHQCOML1CoinsSize, ohqcoml.OHQCOML1CiphertextSize - ohqcoml.MLKEM768CiphertextSize},
		{3, "OHQC-OML-3", ohqcoml.OHQCOML3, ohqcoml.OHQCOML3CoinsSize, ohqcoml.OHQCOML3CiphertextSize - ohqcoml.MLKEM1024CiphertextSize},
		{5, "OHQC-OML-5", ohqcoml.OHQCOML5, ohqcoml.OHQCOML5CoinsSize, ohqcoml.OHQCOML5CiphertextSize - ohqcoml.MLKEM1024CiphertextSize},
	}

	for _, s := range suites {
		for idx := 0; idx < omlCount; idx++ {
			seed := shake256Bytes(fmt.Sprintf("OHQC-OML-KAT-SEED-%s-%d", s.name, idx), 96)
			coins := shake256Bytes(fmt.Sprintf("OHQC-OML-KAT-COINS-%s-%d", s.name, idx), s.coinsLen)

			pk, dkOut, err := ohqcoml.KeyGenDerand(s.ps, seed)
			if err != nil {
				panic(err)
			}
			ct, ss, err := ohqcoml.EncapsDerand(s.ps, pk, coins)
			if err != nil {
				panic(err)
			}
			ssDec, err := ohqcoml.DecapsFromSeed(s.ps, dkOut, ct)
			if err != nil || !bytes.Equal(ss, ssDec) {
				panic("Go DecapsFromSeed mismatch")
			}

			ctTamper1 := append([]byte(nil), ct...)
			ctTamper1[0] ^= 0x01
			rej1, err := ohqcoml.DecapsFromSeed(s.ps, dkOut, ctTamper1)
			if err != nil {
				panic(err)
			}

			ctTamper2 := append([]byte(nil), ct...)
			ctTamper2[s.ct1Bytes] ^= 0x01
			rej2, err := ohqcoml.DecapsFromSeed(s.ps, dkOut, ctTamper2)
			if err != nil {
				panic(err)
			}

			pkSum := sha256.Sum256(pk)
			ctSum := sha256.Sum256(ct)
			printHex(fmt.Sprintf("OHQCOML%d_%d_PK_SHA256", s.level, idx), pkSum[:])
			printHex(fmt.Sprintf("OHQCOML%d_%d_CT_SHA256", s.level, idx), ctSum[:])
			printHex(fmt.Sprintf("OHQCOML%d_%d_SS", s.level, idx), ss)
			printHex(fmt.Sprintf("OHQCOML%d_%d_REJ_CT1", s.level, idx), rej1)
			printHex(fmt.Sprintf("OHQCOML%d_%d_REJ_CT2", s.level, idx), rej2)
		}
	}

	fmt.Printf("_meta_tier=%s\n", ohqcoml.Tier())
	fmt.Printf("_meta_tier_code=%d\n", ohqcoml.TierCode())
}
"""


def parse_kv(output: str) -> dict[str, str]:
    res = {}
    for line in output.splitlines():
        line = line.strip()
        if "=" in line:
            k, v = line.split("=", 1)
            res[k] = v
    return res


def check_introspection(label: str, tier: str, go_map: dict[str, str], c_map: dict[str, str]) -> bool:
    exp_go_tier = "purego" if tier == "purec" else tier
    exp_c_tier = tier
    if go_map.get("_meta_tier") != exp_go_tier or c_map.get("_meta_tier") != exp_c_tier:
        print(
            f"FAIL [{label}] Tier introspection mismatch: Go={go_map.get('_meta_tier')} C={c_map.get('_meta_tier')}",
            file=sys.stderr,
        )
        return False
    if "_meta_tier_code" not in go_map or "_meta_tier_code" not in c_map:
        print(f"FAIL [{label}] TierCode missing", file=sys.stderr)
        return False
    if go_map.get("_meta_tier_code") != c_map.get("_meta_tier_code"):
        print(
            f"FAIL [{label}] TierCode mismatch: Go={go_map.get('_meta_tier_code')} C={c_map.get('_meta_tier_code')}",
            file=sys.stderr,
        )
        return False
    return True


def strip_meta(kv: dict[str, str]) -> dict[str, str]:
    return {k: v for k, v in kv.items() if not k.startswith("_meta_")}


def compare_maps(label: str, go_map: dict[str, str], c_map: dict[str, str]) -> bool:
    if set(go_map.keys()) != set(c_map.keys()):
        missing_c = sorted(set(go_map.keys()) - set(c_map.keys()))
        extra_c = sorted(set(c_map.keys()) - set(go_map.keys()))
        print(f"FAIL [{label}] Key set mismatch: missing_in_C={missing_c}, extra_in_C={extra_c}", file=sys.stderr)
        return False
    for k, go_val in go_map.items():
        c_val = c_map.get(k)
        if c_val != go_val:
            print(f"FAIL [{label}] {k}:\n  Go = {go_val[:128]}\n  C  = {(c_val or '')[:128]}", file=sys.stderr)
            return False
    return True


def _discover_oml_c_srcs() -> list[str]:
    candidates = [
        ("constants.c", "oml_constants.c"),
        ("cpu.c", "oml_cpu.c"),
        ("cpu_amd64.c", "oml_cpu_amd64.c"),
        ("cpu_arm64.c", "oml_cpu_arm64.c"),
        ("cpu_other.c", "oml_cpu_other.c"),
        ("ohqc_oml_purec.c",),
        ("ohqc_oml_amd64.c",),
        ("ohqc_oml_arm64.c",),
        ("ohqc_oml_other.c",),
        ("ohqc_oml_test.c",),
    ]
    srcs = []
    for group in candidates:
        for name in group:
            if (C_REPO / name).exists():
                srcs.append(name)
                break
    return srcs


def _compile_cross_c_binary(
    cc_cmd: list[str],
    tmp: Path,
    arch_tag: str,
    base_srcs: list[str],
    oml_srcs: list[str],
    extra_asm: list[Path],
    out_bin: Path,
) -> None:
    objs: list[str] = []
    for idx, src in enumerate(base_srcs):
        obj = tmp / f"base_{arch_tag}_{idx}_{Path(src).stem}.o"
        subprocess.run(
            [
                *cc_cmd,
                "-fvisibility=hidden",
                "-DOHQC_API=",
                "-I", str(OHQC_C_REPO),
                "-c", str(OHQC_C_REPO / src),
                "-o", str(obj),
            ],
            check=True,
        )
        objs.append(str(obj))
    for idx, src in enumerate(oml_srcs):
        obj = tmp / f"oml_{arch_tag}_{idx}_{Path(src).stem}.o"
        subprocess.run(
            [
                *cc_cmd,
                "-I", str(C_REPO),
                "-I", str(OHQC_C_REPO),
                "-c", str(C_REPO / src),
                "-o", str(obj),
            ],
            check=True,
        )
        objs.append(str(obj))
    subprocess.run(
        [
            *cc_cmd,
            "-static",
            "-I", str(C_REPO),
            "-I", str(OHQC_C_REPO),
            *objs,
            *[str(a) for a in extra_asm],
            "-o", str(out_bin),
        ],
        check=True,
    )


def main() -> int:
    if not GO_REPO.exists():
        print(f"SKIP: Go reference repo {GO_REPO} not found.")
        return 0
    if not OHQC_GO_REPO.exists():
        print(f"SKIP: Base Go repo {OHQC_GO_REPO} not found.")
        return 0

    full_mode = "--full" in sys.argv[1:]
    full_args = ["--full"] if full_mode else []

    go_runs: dict[str, dict[str, str]] = {}
    c_runs: dict[str, dict[str, str]] = {}

    host_mach = platform.machine().lower()
    is_arm64_host = host_mach in ("aarch64", "arm64")
    is_x86_host = host_mach in ("x86_64", "amd64")

    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        make_cmd = ["make", "-C", str(C_REPO)]
        if not sys.platform.startswith(("win", "cygwin", "msys")) and "MSYSTEM" not in os.environ:
            make_cmd.append("OS_LIBS=")
        make_cmd.append("ohqc_oml_test")
        subprocess.run(make_cmd, check=True)
        c_bin_native = C_REPO / "ohqc_oml_test"

        go_mod_dir = tmp / "godump"
        go_mod_dir.mkdir()
        (go_mod_dir / "go.mod").write_text(
            f"module godump\n\ngo 1.24\n\n"
            f"require (\n"
            f"\tgithub.com/everanium/ohqc v0.1.3\n"
            f"\tgithub.com/everanium/ohqc-oml v0.1.3\n"
            f")\n\n"
            f"replace github.com/everanium/ohqc => {OHQC_GO_REPO}\n"
            f"replace github.com/everanium/ohqc-oml => {GO_REPO}\n",
            encoding="utf-8",
        )
        if (GO_REPO / "go.sum").exists():
            shutil.copy(GO_REPO / "go.sum", go_mod_dir / "go.sum")
        (go_mod_dir / "main.go").write_text(GO_DUMPER_SRC, encoding="utf-8")

        subprocess.run(["go", "mod", "tidy"], cwd=go_mod_dir, check=True)
        go_bin_native = tmp / "godump_native"
        subprocess.run(["go", "build", "-o", str(go_bin_native), "."], cwd=go_mod_dir, check=True)

        if is_arm64_host:
            native_arch = "aarch64"
            native_tiers = ["purec", "arm64"]
        elif is_x86_host:
            native_arch = "x86_64"
            native_tiers = ["purec", "pclmul", "avx2", "avx512"]
        else:
            native_arch = host_mach
            native_tiers = ["purec"]

        for tier in native_tiers:
            c_proc = subprocess.run([str(c_bin_native), "--dump-kat", tier, *full_args], capture_output=True, text=True)
            if c_proc.returncode == 2:
                print(f"SKIP tier {tier} (not supported on current CPU)")
                continue
            assert c_proc.returncode == 0, c_proc.stderr
            go_proc = subprocess.run([str(go_bin_native), tier, *full_args], capture_output=True, text=True, check=True)

            c_raw = parse_kv(c_proc.stdout)
            go_raw = parse_kv(go_proc.stdout)
            if not check_introspection(f"{native_arch}/{tier}", tier, go_raw, c_raw):
                return 1
            c_map = strip_meta(c_raw)
            go_map = strip_meta(go_raw)
            if not compare_maps(f"{native_arch}/{tier}", go_map, c_map):
                return 1
            go_label = f"{native_arch}/{'purego' if tier == 'purec' else tier}"
            c_label = f"{native_arch}/{tier}"
            go_runs[go_label] = go_map
            c_runs[c_label] = c_map
            print(f"PASS [{native_arch:7s} tier={tier:8s}]: {len(go_map)} KAT vectors + introspection checks 100% identical")

            if is_x86_host and tier == "avx2":
                env_base = dict(os.environ, OHQC_DISABLE_AVX2_SUBFEAT="1")
                c_base = subprocess.run(
                    [str(c_bin_native), "--dump-kat", "avx2", *full_args],
                    env=env_base, capture_output=True, text=True, check=True,
                )
                c_base_map = strip_meta(parse_kv(c_base.stdout))
                if not compare_maps("x86_64/avx2_baseline", go_map, c_base_map):
                    return 1
                c_runs["x86_64/avx2_base"] = c_base_map
                print(f"PASS [x86_64  tier=avx2_base]: {len(c_base_map)} KAT vectors 100% identical")

        base_c_srcs = [
            "constants.c", "cpu.c", "cpu_amd64.c", "cpu_arm64.c", "cpu_other.c",
            "ohqc_purec.c", "ohqc_amd64.c", "ohqc_arm64.c", "ohqc_other.c",
        ]
        oml_c_srcs = _discover_oml_c_srcs()

        if (
            not is_arm64_host
            and OHQC_C_REPO.exists()
            and shutil.which("aarch64-linux-gnu-gcc")
            and shutil.which("qemu-aarch64-static")
        ):
            c_bin_arm64 = tmp / "ohqc_oml_test_arm64"
            _compile_cross_c_binary(
                ["aarch64-linux-gnu-gcc", "-std=c99", "-O3", "-march=armv8-a+crypto", "-pthread"],
                tmp,
                "arm64",
                base_c_srcs,
                oml_c_srcs,
                [OHQC_C_REPO / "ohqc_arm64.S", C_REPO / "ohqc_oml_arm64.S"],
                c_bin_arm64,
            )
            go_bin_arm64 = tmp / "godump_arm64"
            env = dict(os.environ, GOOS="linux", GOARCH="arm64", CGO_ENABLED="0")
            subprocess.run(["go", "build", "-o", str(go_bin_arm64), "."], cwd=go_mod_dir, env=env, check=True)

            for tier in ["purec", "arm64"]:
                c_proc = subprocess.run(
                    ["qemu-aarch64-static", "-cpu", "max", str(c_bin_arm64), "--dump-kat", tier, *full_args],
                    capture_output=True, text=True, check=True,
                )
                go_proc = subprocess.run(
                    ["qemu-aarch64-static", "-cpu", "max", str(go_bin_arm64), tier, *full_args],
                    capture_output=True, text=True, check=True,
                )
                c_raw = parse_kv(c_proc.stdout)
                go_raw = parse_kv(go_proc.stdout)
                if not check_introspection(f"aarch64/{tier}", tier, go_raw, c_raw):
                    return 1
                c_map = strip_meta(c_raw)
                go_map = strip_meta(go_raw)
                if not compare_maps(f"aarch64/{tier}", go_map, c_map):
                    return 1
                go_label = f"aarch64/{'purego' if tier == 'purec' else tier}"
                c_label = f"aarch64/{tier}"
                go_runs[go_label] = go_map
                c_runs[c_label] = c_map
                print(f"PASS [aarch64 tier={tier:8s}]: {len(go_map)} KAT vectors + introspection checks 100% identical")

        s390x_cc = None
        if not is_arm64_host:
            if shutil.which("s390x-linux-gnu-gcc"):
                s390x_cc = ["s390x-linux-gnu-gcc", "-std=c99", "-O2", "-pthread"]
            elif shutil.which("zig"):
                s390x_cc = ["zig", "cc", "-target", "s390x-linux-musl", "-std=c99", "-O2", "-pthread"]

        if s390x_cc is not None and OHQC_C_REPO.exists() and shutil.which("qemu-s390x-static"):
            c_bin_s390x = tmp / "ohqc_oml_test_s390x"
            _compile_cross_c_binary(
                s390x_cc,
                tmp,
                "s390x",
                base_c_srcs,
                oml_c_srcs,
                [],
                c_bin_s390x,
            )
            go_bin_s390x = tmp / "godump_s390x"
            env = dict(os.environ, GOOS="linux", GOARCH="s390x", CGO_ENABLED="0")
            subprocess.run(["go", "build", "-o", str(go_bin_s390x), "."], cwd=go_mod_dir, env=env, check=True)

            c_proc = subprocess.run(
                ["qemu-s390x-static", str(c_bin_s390x), "--dump-kat", "purec", *full_args],
                capture_output=True, text=True, check=True,
            )
            go_proc = subprocess.run(
                ["qemu-s390x-static", str(go_bin_s390x), "purec", *full_args],
                capture_output=True, text=True, check=True,
            )
            c_raw = parse_kv(c_proc.stdout)
            go_raw = parse_kv(go_proc.stdout)
            if not check_introspection("s390x/purec", "purec", go_raw, c_raw):
                return 1
            c_map = strip_meta(c_raw)
            go_map = strip_meta(go_raw)
            if not compare_maps("s390x/purec", go_map, c_map):
                return 1
            go_runs["s390x/purego"] = go_map
            c_runs["s390x/purec"] = c_map
            print(f"PASS [s390x   tier=purec   ]: {len(go_map)} KAT vectors + introspection checks 100% identical (Big-Endian)")

    print("\n--- Cross-Language Cartesian Product Matrix Check: Go[tier_A] x C[tier_B] ---")
    pairs_checked = 0
    for go_label, go_map in go_runs.items():
        for c_label, c_map in c_runs.items():
            if not compare_maps(f"Matrix Go[{go_label}] <-> C[{c_label}]", go_map, c_map):
                return 1
            pairs_checked += 1
            print(f"PASS Matrix Pair [{pairs_checked:2d}]: Go[{go_label:16s}] <-> C[{c_label:16s}] ({len(go_map)} KAT vectors)")

    print(
        f"\nALL CROSS-LANGUAGE GO <-> C KAT CHECKS PASSED "
        f"({len(go_runs)} Go tiers x {len(c_runs)} C tiers = {pairs_checked} matrix pairs)."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
