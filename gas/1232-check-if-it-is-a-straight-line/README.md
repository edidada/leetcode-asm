# 1232. Check If It Is a Straight Line（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-it-is-a-straight-line/)

## 思路

取前两个点确定方向向量 (dx, dy)，其余点必须满足叉积为零。

## GAS 要点

- 坐标差先用 movslq 扩成 64 位再相乘，保证叉积不溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
