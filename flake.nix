{
  description = "device-gateway: 设备接入网关（epoll + 线程池 + TLV 协议 + SQLite）";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      cross = pkgs.pkgsCross.aarch64-multiplatform;
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          # 编译与构建
          gcc cmake ninja binutils pkg-config
          # 调试与性能
          gdb valgrind strace perf
          # 运行与验证
          qemu sqlite python3 git
          # aarch64 交叉工具链（二进制名 aarch64-unknown-linux-gnu-gcc）
          cross.stdenv.cc
        ];
        shellHook = ''
          echo "== device-gateway devshell =="
          echo "native : $(gcc --version | head -1)"
          echo "cross  : $(aarch64-unknown-linux-gnu-gcc --version | head -1)"
          echo "qemu   : $(qemu-aarch64 --version | head -1)"
        '';
      };
    };
}