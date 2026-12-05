# 3178. Find the Child Who Has the Ball After K Seconds

[LeetCode](https://leetcode.com/problems/find-the-child-who-has-the-ball-after-k-seconds/)

## 思路

球的移动以 `2 * (n - 1)` 秒为一个周期。取 `t = k % (2 * (n - 1))`：若 `t < n`，位置是 `t`；否则位置是 `2 * (n - 1) - t`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
