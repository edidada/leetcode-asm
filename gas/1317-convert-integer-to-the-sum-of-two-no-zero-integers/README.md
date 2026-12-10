# 1317. Convert Integer to the Sum of Two No-Zero Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-integer-to-the-sum-of-two-no-zero-integers/)

## 思路

从小到大枚举 A，检查 A 与 B = n-A 的十进制表示都不含 0。

## GAS 要点

- 检查函数用 divl 逐位取余，遇到 0 立即换下一个 A。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
