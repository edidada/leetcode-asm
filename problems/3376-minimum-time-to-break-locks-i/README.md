# 3376. Minimum Time to Break Locks I

[LeetCode](https://leetcode.com/problems/minimum-time-to-break-locks-i/)

## 思路

n 很小，用位掩码 DP。设 `dp[mask]` 为打碎 mask 中所有锁的最小总时间，
已有 `popcount(mask)` 把锁被打碎，当前倍率 `X = 1 + k * popcount(mask)`。
枚举下一把未打碎的锁 i，代价为 `ceil(strength[i] / X)`。

## 复杂度

- 时间：O(2^n * n)
- 空间：O(2^n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
