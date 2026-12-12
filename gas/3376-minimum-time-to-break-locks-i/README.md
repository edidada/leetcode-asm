# 3376. Minimum Time to Break Locks I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-to-break-locks-i/)

## 思路

n 很小，用位掩码 DP。设 `dp[mask]` 为打碎 mask 中所有锁的最小总时间，
已有 `popcount(mask)` 把锁被打碎，当前倍率 `X = 1 + k * popcount(mask)`。
枚举下一把未打碎的锁 i，代价为 `ceil(strength[i] / X)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n * n)
- 空间：O(2^n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
