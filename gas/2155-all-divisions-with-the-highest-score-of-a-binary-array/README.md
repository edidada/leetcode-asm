# 2155. All Divisions With the Highest Score of a Binary Array（GAS 版）

[LeetCode](https://leetcode.com/problems/all-divisions-with-the-highest-score-of-a-binary-array/)

## 思路

在下标 `i` 处划分时，分数等于 `nums[0..i-1]` 中 0 的个数加上 `nums[i..n-1]` 中 1 的个数。先统计整个数组 1 的总数，再从左到右维护左侧 0 和左侧 1 的个数，即可 O(1) 算出每个划分点的分数。第一遍求最大分数，第二遍收集所有达到最大分数的下标。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

