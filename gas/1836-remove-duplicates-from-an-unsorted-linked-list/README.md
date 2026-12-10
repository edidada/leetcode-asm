# 1836. Remove Duplicates From an Unsorted Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-an-unsorted-linked-list/)

## 思路

先统计每个值出现次数，再删除出现次数大于 1 的节点，保留唯一值。

## GAS 要点

- 结点 val 在偏移 0、next 在偏移 8；先单独处理头部连续需要删除的情况。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
