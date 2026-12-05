# 1716. Calculate Money in Leetcode Bank

[LeetCode](https://leetcode.com/problems/calculate-money-in-leetcode-bank/)

## 思路

第 `w` 周（从 1 开始）每天分别存入 `w, w+1, ..., w+6`，一周合计 `7w + 21`。先算完整周的总和，再对剩余 `rem` 天按 `week = weeks + 1` 累加 `week, week+1, ..., week+rem-1`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
