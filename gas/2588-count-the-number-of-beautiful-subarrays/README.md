# 2588. Count the Number of Beautiful Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-beautiful-subarrays/)

## 思路

一次操作把同一位上的两个 1 同时清掉，因此子数组能全部清零当且仅当每一位上 1 的个数为偶数，也就是子数组异或和为 0。

转化为前缀异或：统计有多少对下标前缀异或相同。前缀异或先放入一个 0（表示空前缀），之后依次计算并入表，答案累加同值已出现的次数。哈希表用开放寻址线性探测。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(2^20)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
