# GAS（GNU Assembler）实现目录

本目录是 `linux_gas` 分支的实验区，用 **GAS / AT&T 语法**（`.s` 文件）实现 LeetCode 题目，与仓库主线的 NASM 实现形成对照。

## 设计约束

- 与主线 `problems/` 完全隔离：**未改动** `CMakeLists.txt`、`.github/workflows/ci.yml`、`include/`、`tests/` 及任何已有文件。
- 汇编器使用 GNU `as`，链接器使用 `gcc`；C 测试驱动直接复用仓库现有的 `include/leetcode.h` 与 `tests/test_util.h`。
- 编译与测试**只在 GitHub Actions（Linux x86-64）上执行**，由 `.github/workflows/gas-ci.yml` 负责；本机与 WSL 均不编译。
- 本目录和 workflow 文件均为**纯新增文件**，将来把 `linux_gas` 合并回 `main` 不会产生文件冲突。

## 目录结构

每个题号一个子目录，包含：

- `solution.s` — GAS / AT&T 语法实现（System V AMD64 ABI）
- `test.c` — 从主线 `problems/` 复制的 C 测试驱动
- `README.md` — 思路与复杂度说明

## 当前题目

| 题号 | 题目 | 实现要点 |
|------|------|----------|
| 1 | Two Sum | 双重循环 + RIP 相对寻址静态结果缓冲区 |
| 136 | Single Number | XOR 全部元素 |
| 268 | Missing Number | 下标与元素整体异或 |
| 704 | Binary Search | 无符号右移求中点，三路分支收缩区间 |
