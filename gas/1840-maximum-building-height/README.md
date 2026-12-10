# 1840. Maximum Building Height（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-building-height/)

## 思路

加入 (1,0) 与 (n,n-1) 两个哨兵并按位置排序，双向收紧高度上界，再在相邻限制之间求峰值。

## GAS 要点

- 位置与高度打包成 64 位键；同位置去重保留最小高度；峰值等于两端高度加距离后除以二。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log m)
- 空间：O(m)
