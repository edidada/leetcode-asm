# 1805. Number of Different Integers in a String

[LeetCode](https://leetcode.com/problems/number-of-different-integers-in-a-string/)

## 思路

扫描字符串，取出每一段连续数字。数字可能长达 1000 位，无法放入整数，因此去掉前导零后只保存指针和长度，用字符串比较去重；长度不同的数字一定不同。

## 复杂度

- 时间：O(n²)（最坏情况下每个数字都与已记录的数字比较）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
