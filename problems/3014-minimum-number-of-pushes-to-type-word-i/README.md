# 3014. Minimum Number of Pushes to Type Word I

[LeetCode](https://leetcode.com/problems/minimum-number-of-pushes-to-type-word-i/)

## 思路

键盘有 8 个按键，每个按键上第 1 个字母按 1 次、第 2 个按 2 次、第 3 个按 3 次……为了让总按键次数最少，应把出现次数最多的字母安排在代价最低的位置。统计 26 个字母的频次后降序排序，第 `i` 个字母的代价为 `i / 8 + 1`，加权求和。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
