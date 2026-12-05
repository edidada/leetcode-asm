# 1154. Day of the Year

[LeetCode](https://leetcode.com/problems/day-of-the-year/)

## 思路

直接解析 `YYYY-MM-DD` 的年份、月份和日期。用月份前缀和表得到当月之前的天数，再加上日期；若为闰年且月份大于 2，则额外加 1。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
