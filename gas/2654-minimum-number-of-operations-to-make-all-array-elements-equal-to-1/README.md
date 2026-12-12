# 2654. Minimum Number of Operations to Make All Array Elements Equal to 1（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-all-array-elements-equal-to-1/)

## 思路

操作只会把相邻两个数变成它们的 gcd，值单调不增。

- 若数组里已有 1：其余每个数各用一次操作即可，答案 `n - count(1)`。
- 若没有 1：必须先造出一个 1，代价是某个连续子数组「变成 1」的操作数（长度 − 1），所以取 gcd 为 1 的最短子数组长度 `L`，答案为 `(L-1) + (n-1)`；不存在这样的子数组返回 −1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log V)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
