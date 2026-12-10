# 1906. Minimum Absolute Difference Queries（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-absolute-difference-queries/)

## 思路

值域只有 1..100，为每个取值预处理前缀出现次数，查询时扫描 1..100 求相邻出现值的最小间隔。

## GAS 要点

- 前缀表按 (v-1)*(n+1) 偏移布局；某值是否出现由区间前缀差判断，全不重复时答案为 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(100*n + 100*q)
- 空间：O(100*n)
