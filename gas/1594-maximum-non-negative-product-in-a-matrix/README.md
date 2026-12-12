# 1594. Maximum Non Negative Product in a Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-non-negative-product-in-a-matrix/)

## 思路

路径乘积的符号会被负数翻转，所以每个格子要同时记录到达该格的最大乘积和最小乘积（最小乘积可能是很负的数，再乘一个负数就变成很大的正数）。

转移时从上、左两个方向各取 `max*cur`、`min*cur` 更新最大/最小值。最后若终点最大乘积为负返回 -1，否则对 1e9+7 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(mn)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
