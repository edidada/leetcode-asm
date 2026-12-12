# 3702. Longest Subsequence With Non-Zero Bitwise XOR（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-subsequence-with-non-zero-bitwise-xor/)

## 思路

分三种情况：

- 数组全是 0：任何子序列异或都是 0，返回 0；
- 整体异或不为 0：直接取整个数组，返回 `n`；
- 整体异或为 0：去掉任意一个非零元素 `x`，剩余异或变成 `x ≠ 0`，返回 `n - 1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
