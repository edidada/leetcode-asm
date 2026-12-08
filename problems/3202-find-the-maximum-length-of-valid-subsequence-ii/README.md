# 3202. Find the Maximum Length of Valid Subsequence II

[LeetCode](https://leetcode.com/problems/find-the-maximum-length-of-valid-subsequence-ii/)

## 思路

设合法子序列所有相邻元素之和模 k 都等于 `target`。定义 `dp[target][r]` 为以余数 r 结尾的最长长度。处理新元素 `x`（余数 `rx`）时，枚举 `target`，前一个余数必须是 `(target - rx + k) % k`，更新后取所有状态的最大值。

## 复杂度

- 时间：O(nk + k²)
- 空间：O(k²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
