# 822. Card Flipping Game

[LeetCode](https://leetcode.com/problems/card-flipping-game/)

## 思路

如果一张牌正反面数字相同，这个数字无论怎么翻都会出现，因此永远不能成为答案（标记为坏）。其余数字中取最小值即可。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
