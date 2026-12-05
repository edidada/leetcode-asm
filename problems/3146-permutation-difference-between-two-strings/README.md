# 3146. Permutation Difference between Two Strings

[LeetCode](https://leetcode.com/problems/permutation-difference-between-two-strings/)

## 思路

先用一个下标表记录 `t` 中每个字母出现的位置，再遍历 `s`，对每个位置累加 `|i - pos(s[i])|`。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个下标的固定表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
