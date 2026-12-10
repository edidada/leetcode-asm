# 1409. Queries on a Permutation With Key（GAS 版）

[LeetCode](https://leetcode.com/problems/queries-on-a-permutation-with-key/)

## 思路

用数组模拟排列 1..m，对每个查询线性查找位置并记录，然后把该元素移到最前面。

## GAS 要点

- 右移从位置 p 开始倒序搬运，最后把查询值写到下标 0。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q*m)
- 空间：O(m)
