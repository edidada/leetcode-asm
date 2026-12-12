# 812. Largest Triangle Area（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-triangle-area/)

## 思路

三点叉积的绝对值等于两倍面积。枚举所有三元组取最大叉积，最后除以 2。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

