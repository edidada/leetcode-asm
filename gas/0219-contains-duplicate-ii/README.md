# 219. Contains Duplicate II（GAS 版）

[LeetCode](https://leetcode.com/problems/contains-duplicate-ii/)

## 思路

哈希表记录每个值最近出现的下标，命中时判断下标差是否 <= k。

## GAS 要点

- 额外维护 cn_last 数组存最近下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
