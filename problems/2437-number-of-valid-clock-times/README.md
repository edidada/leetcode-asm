# 2437. Number of Valid Clock Times

[LeetCode](https://leetcode.com/problems/number-of-valid-clock-times/)

## 思路

直接枚举 `00:00` 到 `23:59` 共 1440 个时刻，逐位与模式比较：`?` 匹配任意数字，`:` 必须匹配。统计完全匹配的时刻数。

## 复杂度

- 时间：O(24 · 60) = O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
