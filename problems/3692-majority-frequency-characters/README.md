# 3692. Majority Frequency Characters

[LeetCode](https://leetcode.com/problems/majority-frequency-characters/)

## 思路

统计每个字母的频率后按频率分组，取“字母个数最多”的频率组；数量并列时取频率更大的一组。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
