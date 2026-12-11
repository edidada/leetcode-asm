# 2682. Find the Losers of the Circular Game（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-losers-of-the-circular-game/)

## 思路

从朋友 1 开始，第 i 次传球走 i * k 步（对 n 取模）。用一个布尔数组记录谁拿到过球，当球传回已经访问过的人时停止，最后收集从未访问过的编号。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

