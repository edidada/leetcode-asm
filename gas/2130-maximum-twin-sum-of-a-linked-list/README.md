# 2130. Maximum Twin Sum of a Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-twin-sum-of-a-linked-list/)

## 思路

孪生节点是第 `i` 个和第 `n - 1 - i` 个节点。先把链表中的值复制到数组，再用左右两个指针从两端向中间移动，取所有孪生和的最大值。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

