# 495. Teemo Attacking

[LeetCode](https://leetcode.com/problems/teemo-attacking/)

## 思路

每次攻击先加 duration，若与上次攻击间隔不足 duration 则只加间隔差值。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
