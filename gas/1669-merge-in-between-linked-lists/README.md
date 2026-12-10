# 1669. Merge In Between Linked Lists（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-in-between-linked-lists/)

## 思路

找到第 a-1 个节点和第 b+1 个节点，把 list2 拼进中间。

## GAS 要点

- 结点 next 在偏移 8；先接到 list2 头，再走到 list2 尾接到 after。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)
