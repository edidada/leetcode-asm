# 841. Keys and Rooms（GAS 版）

[LeetCode](https://leetcode.com/problems/keys-and-rooms/)

## 思路

从 0 号房间做 DFS：每进一个房间就把它所有钥匙对应的房间入栈，已访问过的跳过。最后比较访问数与房间数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 钥匙总数)
- 空间：O(n)

