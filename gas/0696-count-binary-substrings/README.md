# 696. Count Binary Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-binary-substrings/)

## 思路

统计相邻 0/1 分组长度，每组与前一组的较小值贡献子串数。

## GAS 要点

- cmovg 取两组长度的较小值后累加。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
