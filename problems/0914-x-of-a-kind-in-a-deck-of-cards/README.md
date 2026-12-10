# 914. X of a Kind in a Deck of Cards

[LeetCode](https://leetcode.com/problems/x-of-a-kind-in-a-deck-of-cards/)

## 思路

统计每个点数的出现次数，把所有次数取最大公约数；只要 gcd ≥ 2 就能按 X = gcd 分组。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
