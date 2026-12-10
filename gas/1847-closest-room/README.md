# 1847. Closest Room（GAS 版）

[LeetCode](https://leetcode.com/problems/closest-room/)

## 思路

房间按面积排序、查询按最小面积排序，离线把满足阈值的房间 id 插入有序数组，再二分找最接近 preferred 的 id。

## GAS 要点

- id 数组用插入排序式的二分插入；距离相等时取较小 id。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+q) log n + n*q)
- 空间：O(n)
