# 3950. Exactly One Consecutive Set Bits Pair（GAS 版）

[LeetCode](https://leetcode.com/problems/exactly-one-consecutive-set-bits-pair/)

## 思路

从最低位开始逐位右移，用 `((n >> i) & 3) == 3` 判定第 `i`、`i+1` 位是否同时为 1，统计符合的位数恰好为 1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
