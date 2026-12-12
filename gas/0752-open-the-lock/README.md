# 752. Open the Lock（GAS 版）

[LeetCode](https://leetcode.com/problems/open-the-lock/)

## 思路

把四位密码压缩成 0..9999 的整数状态，从 0000 开始按层 BFS；每个状态展开 8 个邻居（某一位 +1 或 -1，循环 0-9），死锁状态与已访问状态直接跳过，第一次命中目标状态时的层数即最少转动次数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(10000 * 8)
- 空间：O(10000)

