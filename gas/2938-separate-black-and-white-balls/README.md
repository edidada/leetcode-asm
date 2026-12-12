# 2938. Separate Black and White Balls（GAS 版）

[LeetCode](https://leetcode.com/problems/separate-black-and-white-balls/)

## 思路

从右往左扫，记录已经遇到的 0 的个数；每遇到一个 1，它必须跨过右边所有 0，贡献就是当前 0 的个数。累加即为最少交换次数（64 位）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
