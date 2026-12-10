# 1620. Coordinate with Maximum Network Quality（GAS 版）

[LeetCode](https://leetcode.com/problems/coordinate-with-maximum-network-quality/)

## 思路

坐标范围 0..50，直接枚举每个整数坐标计算信号质量并取最大值。

## GAS 要点

- 用整数判定下取整：m 满足 m*m*d 不大于 (q-m)^2，避免浮点误差；严格更大才更新坐标。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(51*51*n*q)
- 空间：O(1)
