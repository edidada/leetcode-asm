# 2226. Maximum Candies Allocated to K Children（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-candies-allocated-to-k-children/)

## 思路

单调性：若每个孩子分 `m` 颗可行，则更小的 `m` 一定也可行。于是二分答案
`m`，判定条件是对每堆糖果能分出 `candies[i] / m` 份，总和是否不少于 `k`。
先检查 `m = 1` 是否可行，若总数都不够则答案为 0。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log maxCandies)
- 空间：O(1)

