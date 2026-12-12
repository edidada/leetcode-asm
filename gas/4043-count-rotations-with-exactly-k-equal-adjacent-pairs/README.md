# 4043. Count Rotations With Exactly K Equal Adjacent Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/count-rotations-with-exactly-k-equal-adjacent-pairs/)

## 思路

先统计环上相邻相等对总数 T 并记录每一对；旋转 r 恰好丢掉起点为 `(r+n-1) mod n` 的那一对，得分就是 `T - eq[r-1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
