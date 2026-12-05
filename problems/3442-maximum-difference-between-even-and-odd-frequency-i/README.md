# 3442. Maximum Difference Between Even and Odd Frequency I

[LeetCode](https://leetcode.com/problems/maximum-difference-between-even-and-odd-frequency-i/)

## 思路

统计每个字母的出现频次，分别找出最大的奇数频次和最小的偶数频次，
两者之差即为答案。

## 复杂度

- 时间：O(n + 26)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
