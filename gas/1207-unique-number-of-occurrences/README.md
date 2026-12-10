# 1207. Unique Number of Occurrences（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-number-of-occurrences/)

## 思路

先统计每个值出现次数，再检查这些次数是否两两不同。

## GAS 要点

- 出现次数当作 seen 表下标去重，越界已由 n 约束保证。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)
