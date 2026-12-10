# 1775. Equal Sum Arrays With Minimum Number of Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/equal-sum-arrays-with-minimum-number-of-operations/)

## 思路

先让 sum1 不小于 sum2，把两侧能提供的增益按 1..5 分桶，从最大增益开始贪心缩小差值。

## GAS 要点

- 较大数组的元素最多减少 x-1，较小数组的元素最多增加 6-x；每桶使用次数取 min(桶容量, ceil(剩余差值/增益))。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)
