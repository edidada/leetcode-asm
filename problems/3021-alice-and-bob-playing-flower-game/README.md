# 3021. Alice and Bob Playing Flower Game

[LeetCode](https://leetcode.com/problems/alice-and-bob-playing-flower-game/)

## 思路

Alice 获胜当且仅当 `x + y` 为奇数，也就是 `x`、`y` 一奇一偶。答案为 `n` 中奇数个数乘 `m` 中偶数个数，加上 `n` 中偶数个数乘 `m` 中奇数个数。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
