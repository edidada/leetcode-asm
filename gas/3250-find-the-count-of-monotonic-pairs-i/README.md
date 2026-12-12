# 3250. Find the Count of Monotonic Pairs I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-count-of-monotonic-pairs-i/)

## 思路

要求 `a` 非降、`b` 非增，并且 `a[i] + b[i] = nums[i]`。
因此 `b[i] = nums[i] - a[i]`，`b` 非增等价于

`a[i] - a[i-1] >= nums[i] - nums[i-1]`。

定义 `dp[i][v]` 为前 `i` 个位置且 `a[i] = v` 的方案数，则

`dp[i][v] = sum(dp[i-1][u])`，其中
`u <= min(nums[i-1], v - (nums[i] - nums[i-1]))`。

用前缀和把每个 `i` 的转移降到 O(nums[i])，总复杂度
O(numsSize * max(nums))。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * max(nums))
- 空间：O(max(nums))

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
