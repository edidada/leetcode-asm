# 874. Walking Robot Simulation（GAS 版）

[LeetCode](https://leetcode.com/problems/walking-robot-simulation/)

## 思路

把障碍物坐标编码成 64 位整数 `(x+10000)*20001 + (y+10000)` 并排序，模拟时每一步用二分查找判断目标格是否被占用；撞墙就停在原地换下一条指令。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log k + 总步数·log k)
- 空间：O(k)
