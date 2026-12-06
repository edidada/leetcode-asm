# 1360. Number of Days Between Two Dates

[LeetCode](https://leetcode.com/problems/number-of-days-between-two-dates/)

## 思路

解析 `YYYY-MM-DD`，把日期转换为从公元 1 年 1 月 1 日起的绝对天数：先按年份累计 365 天并加上闰年修正，再累加当月之前的天数，最后加上日。两个天数相减后取绝对值。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
