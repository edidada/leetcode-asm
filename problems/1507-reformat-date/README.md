# 1507. Reformat Date

[LeetCode](https://leetcode.com/problems/reformat-date/)

## 思路

解析出日、月份英文缩写和年份，查表得到月份数字，再按 `YYYY-MM-DD` 格式输出，不足两位的月和日补零。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
