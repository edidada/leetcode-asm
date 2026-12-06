# 1025. Divisor Game

[LeetCode](https://leetcode.com/problems/divisor-game/)

## 思路

偶数必胜、奇数必败：偶数总能减去 1 交给对手一个奇数，奇数只能交给对手偶数。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
