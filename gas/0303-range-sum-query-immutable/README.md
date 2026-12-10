# 303. Range Sum Query - Immutable（GAS 版）

[LeetCode](https://leetcode.com/problems/range-sum-query-immutable/)

## 思路

前缀和：pref[i+1] = pref[i] + nums[i]，区间和用两次前缀和相减。

## GAS 要点

- 两个函数分别导出 buildPrefix / sumRange，sumRange 用 movslq 扩展下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1) 查询
- 空间：O(n)
