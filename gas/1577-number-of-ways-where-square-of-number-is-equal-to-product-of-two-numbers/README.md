# 1577. Number of Ways Where Square of Number Is Equal to Product of Two Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-where-square-of-number-is-equal-to-product-of-two-numbers/)

## 思路

把两数组计数排序后，对每个元素的平方用双指针统计另一个数组中乘积相等的无序对。

## GAS 要点

- 双指针命中时分别统计左右相同值的个数相乘；相同值相邻时用组合数 C(cnt,2)。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+m) * V)
- 空间：O(V)
