# 2342. Max Sum of a Pair With Equal Sum of Digits

[LeetCode](https://leetcode.com/problems/max-sum-of-a-pair-with-equal-sum-of-digits/)

## 思路

正整数最多 10 位，数位和不会超过 81，可以直接用数组按数位和分组。每组只关心最大的两个数：遍历时维护最大值和次大值，若次大值存在，就用两者之和更新答案。

## 复杂度

- 时间：O(n log V)（`V` 为数字大小，位数最多 10）
- 空间：O(1)（固定 82 组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
