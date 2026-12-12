# 3739. Count Subarrays With Majority Element II（GAS 版）

[LeetCode](https://leetcode.com/problems/count-subarrays-with-majority-element-ii/)

## 思路

把等于 target 的元素记 +1、其它记 -1，子数组里 target 是严格多数等价于该段和 > 0。于是对前缀和 P，答案就是满足 i<j 且 P[i] < P[j] 的对数。用树状数组按 P 的取值范围（[-n, n]）统计即可，O(n log n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
