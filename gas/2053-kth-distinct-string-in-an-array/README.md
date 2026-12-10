# 2053. Kth Distinct String in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/kth-distinct-string-in-an-array/)

## 思路

对每个字符串统计全数组出现次数，返回第 k 个只出现一次的字符串。

## GAS 要点

- 比较用逐字符相等判断；不存在时返回指向空串的只读地址。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * L)
- 空间：O(1)
