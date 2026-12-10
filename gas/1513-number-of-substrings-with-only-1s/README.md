# 1513. Number of Substrings With Only 1s（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-substrings-with-only-1s/)

## 思路

统计每段连续 1 的长度 L，该段贡献 L*(L+1)/2 个子串，最后对 1e9+7 取模。

## GAS 要点

- 用 64 位累加避免溢出，结尾处也要冲刷最后一段。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
