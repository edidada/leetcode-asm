# 3726. Remove Zeros in Decimal Representation（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-zeros-in-decimal-representation/)

## 思路

把十进制各位从低位到高位拆到缓冲区，再从高位往低位重新拼成整数，遇到 0 就跳过。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
