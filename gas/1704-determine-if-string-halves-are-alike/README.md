# 1704. Determine if String Halves Are Alike（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-if-string-halves-are-alike/)

## 思路

分别统计前后两半中元音字母的个数，相等即返回真。

## GAS 要点

- 判元音的子例程先用 or 32 统一成小写再比较五个字母。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
