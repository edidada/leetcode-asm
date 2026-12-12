# 3159. Find Occurrences of an Element in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-occurrences-of-an-element-in-an-array/)

## 思路

第一次遍历 `nums`，按顺序记录所有等于 `x` 的元素下标。之后对每个查询 `q`，
若 `q` 小于等于出现次数，答案为第 q 次出现的下标，否则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)

