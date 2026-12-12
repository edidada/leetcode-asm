# 757. Set Intersection Size At Least Two（GAS 版）

[LeetCode](https://leetcode.com/problems/set-intersection-size-at-least-two/)

## 思路

把所有区间按右端点升序排序，贪心地维护已选点中最大的两个 p1<p2：若 l<=p1 说明区间已包含两点；若 l<=p2 只需补右端点 r；否则补 r-1 与 r 两点。这样每个区间消耗的点最少且不会浪费较大的点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2) 排序 + O(n)
- 空间：O(n)

