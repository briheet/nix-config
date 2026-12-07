{ pkgs, ... }:
{

  home.packages = with pkgs; [
    (nerd-fonts.victor-mono)
    awscli2
    cf-tool
    glow
    railway
    devenv
    graphviz
    pkg-config
    hwloc
    ffmpeg
    delta
    protobuf
    delve
    bun
    cargo-flamegraph
    cf-tool
    lld
    lldb
    gh
    vim
    git
    nodejs
    docker
    docker-compose
    ripgrep
    ranger
    tree
    btop
    subversion
    clippy
    # obsidian
    pnpm
    hyperfine
    direnv
    uv
    mosh
    duckdb
  ];

}
