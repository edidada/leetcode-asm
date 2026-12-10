# 2038. Remove Colored Pieces if Both Neighbors are the Same Color（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-colored-pieces-if-both-neighbors-are-the-same-color/)

## 思路

统计 Alice 与 Bob 各自还能删掉的棋子数，多者获胜。

## GAS 要点

- 只需检查长度为 3 的同色窗口，两端越界自然结束。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
