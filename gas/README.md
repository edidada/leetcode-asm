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

## 当前进度

共 **54 道**题（截至 2026-12-10），全部由 `GAS CI` 的 `linux-x86_64-gas` 作业逐题汇编、链接并运行测试。

| 题号 | 题目 | 实现要点 |
|------|------|----------|
| 1 | Two Sum | 双重循环 + RIP 相对寻址静态结果缓冲区 |
| 136 | Single Number | XOR 全部元素 |
| 268 | Missing Number | 下标与元素整体异或 |
| 704 | Binary Search | 无符号右移求中点，三路分支收缩区间 |

### 本轮新增（0002–0101 按题号递增，共 50 题）

`2, 7, 9, 11, 13, 14, 19, 20, 21, 26, 27, 28, 33, 34, 35, 41, 42, 50, 53, 54, 55, 56, 58, 59,
62, 63, 64, 66, 67, 69, 70, 72, 73, 74, 75, 80, 81, 83, 84, 86, 88, 89, 91, 92, 94, 96, 97, 98, 100, 101`

每题目录下都有独立 `README.md` 说明思路、GAS 要点与复杂度；其中链表/树题沿用主线的结点布局
（`ListNode`：`val` 偏移 0、`next` 偏移 8；`TreeNode`：`val` 0、`left` 8、`right` 16）。