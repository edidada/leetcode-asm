# 1349. Maximum Students Taking Exam（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-students-taking-exam/)

## 思路

按行状压 DP。`m ≤ 8`，一行的座位选择是一个 `m` 位掩码，合法条件：

1. 不能坐在坏椅子上（掩码必须是本行可用位的子集）；
2. 同一行不能左右相邻（掩码不能有相邻的两个 1）；
3. 与上一行不能有左上、右上对角相邻：`cur & (prev<<1)` 与 `cur & (prev>>1)` 都必须为 0（竖直方向允许相邻）。

`dp[mask]` 记录上一行状态为 `mask` 时的最大人数，逐行转移，答案为最后一行的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · 4^m)
- 空间：O(2^m)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
