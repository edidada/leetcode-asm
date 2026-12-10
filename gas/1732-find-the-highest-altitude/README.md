# 1732. Find the Highest Altitude（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-highest-altitude/)

## 思路

从海拔 0 开始累加 gain，过程中记录最大海拔。

## GAS 要点

- 最大值更新用 cmovl 一条指令完成。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
