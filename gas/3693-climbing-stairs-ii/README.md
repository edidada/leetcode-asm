# 3693. Climbing Stairs II（GAS 版）

[LeetCode](https://leetcode.com/problems/climbing-stairs-ii/)

## 思路

线性 DP。设 `dp[j]` 为从 0 号台阶跳到第 `j` 号台阶的最小总花费：

```
dp[0] = 0
dp[j] = costs[j] + min(dp[j-1] + 1, dp[j-2] + 4, dp[j-3] + 9)
```

因为每步只能跳 1/2/3 级，代价里的 `(j - i)²` 就是 1/4/9。答案 `dp[n]`，用 64 位累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
