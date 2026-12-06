# 2048. Next Greater Numerically Balanced Number

[LeetCode](https://leetcode.com/problems/next-greater-numerically-balanced-number/)

## 思路

数值平衡数的定义是：数字 `d` 出现次数恰好为 `d` 次。由于 `n ≤ 10⁶`，从 `n + 1` 开始逐个枚举，统计各位数字出现次数并验证条件即可，第一个满足的数就是答案。

## 复杂度

- 时间：O(答案 × log 答案)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
