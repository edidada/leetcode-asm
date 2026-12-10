# 757. Set Intersection Size At Least Two

[LeetCode](https://leetcode.com/problems/set-intersection-size-at-least-two/)

## 思路

把所有区间按右端点升序排序，贪心地维护已选点中最大的两个 p1<p2：若 l<=p1 说明区间已包含两点；若 l<=p2 只需补右端点 r；否则补 r-1 与 r 两点。这样每个区间消耗的点最少且不会浪费较大的点。

## 复杂度

- 时间：O(n^2) 排序 + O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
