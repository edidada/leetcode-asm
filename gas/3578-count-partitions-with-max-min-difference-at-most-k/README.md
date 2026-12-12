# 3578. Count Partitions With Max-Min Difference at Most K（GAS 版）

[LeetCode](https://leetcode.com/problems/count-partitions-with-max-min-difference-at-most-k/)

## 思路

`dp[i]` 表示前 `i` 个元素的分区方案数。最后一段的起点 `j` 需满足 `nums[j..i-1]` 的最大值与最小值之差不超过 `k`。用两个单调队列维护窗口最值，移动左边界 `L`；则 `dp[i] = S[i-1] - S[L-1]`，其中 `S` 是 `dp` 的前缀和。所有运算对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
