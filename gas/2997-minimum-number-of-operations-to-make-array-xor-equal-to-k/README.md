# 2997. Minimum Number of Operations to Make Array XOR Equal to K（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-array-xor-equal-to-k/)

## 思路

一次操作可以翻转数组中某个数的任意一个二进制位。所有元素异或得到 `x`，要变成 `k` 只需翻转 `x ^ k` 中为 1 的位，因此答案就是 `x ^ k` 的 popcount。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + log V)
- 空间：O(1)

