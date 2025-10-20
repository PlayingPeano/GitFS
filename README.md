# GitFS

Mount remote Git repositories as filesystem with lazy loading.

## Build

```bash
make
```

## Usage

```bash
./gitfs <remote-url> <mountpoint> [-f]
```

Example:
```bash
./gitfs https://github.com/mit-pdos/xv6-riscv.git /tmp/mnt -f
```

## Requirements

- libgit2
- fuse3
- git

## Unmount

```bash
fusermount -u /tmp/mnt
```
