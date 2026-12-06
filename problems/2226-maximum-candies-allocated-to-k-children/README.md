# 2226. Maximum Candies Allocated to K Children

[LeetCode](https://leetcode.com/problems/maximum-candies-allocated-to-k-children/)

## 思路

单调性：若每个孩子分 `m` 颗可行，则更小的 `m` 一定也可行。于是二分答案
`m`，判定条件是对每堆糖果能分出 `candies[i] / m` 份，总和是否不少于 `k`。
先检查 `m = 1` 是否可行，若总数都不够则答案为 0。

## 复杂度

- 时间：O(n log maxCandies)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
