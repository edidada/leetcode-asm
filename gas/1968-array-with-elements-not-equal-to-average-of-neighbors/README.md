# 1968. Array With Elements Not Equal to Average of Neighbors（GAS 版）

[LeetCode](https://leetcode.com/problems/array-with-elements-not-equal-to-average-of-neighbors/)

## 思路

先升序排序，再把较小的一半放偶数下标、较大的一半放奇数下标，任意相邻三元素都不会等差。

## GAS 要点

- 交错公式为偶数位取 k、奇数位取 k+mid，mid 为 (n+1)/2。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
