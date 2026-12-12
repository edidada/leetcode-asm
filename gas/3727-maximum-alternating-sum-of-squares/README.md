# 3727. Maximum Alternating Sum of Squares（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-alternating-sum-of-squares/)

## 思路

平方之后元素的正负号就无关了，而加号位置的个数固定是 ceil(n/2)。要最大化“加号位置之和 - 减号位置之和”，就让最大的 ceil(n/2) 个平方值都放到加号位置，其余放减号位置。排序后直接算即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
