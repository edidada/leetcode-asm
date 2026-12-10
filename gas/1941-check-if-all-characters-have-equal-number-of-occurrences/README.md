# 1941. Check if All Characters Have Equal Number of Occurrences（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-all-characters-have-equal-number-of-occurrences/)

## 思路

统计 26 个字母的出现次数，所有非零次数必须相等。

## GAS 要点

- 计数表放在栈上；以第一个非零次数为基准逐个比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
