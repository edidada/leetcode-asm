# 3251. Find the Count of Monotonic Pairs II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-count-of-monotonic-pairs-ii/)

## 思路

与 3250 完全相同的动态规划，只是本题 `nums[i]` 最大到 1000。

令 `dp[i][v]` 表示前 `i` 个位置且 `a[i] = v` 的方案数。由
`b[i] = nums[i] - a[i]` 及 `b` 非增可得

`dp[i][v] = sum(dp[i-1][u])`，
`u <= min(nums[i-1], v - (nums[i] - nums[i-1]))`。

用前缀和把转移降到 O(1)，总复杂度 O(n * 1000)，答案对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * max(nums))
- 空间：O(max(nums))

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
