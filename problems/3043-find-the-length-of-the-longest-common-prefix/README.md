# 3043. Find the Length of the Longest Common Prefix

[LeetCode](https://leetcode.com/problems/find-the-length-of-the-longest-common-prefix/)

## 思路

把 `arr1` 中每个数字的所有十进制前缀插入哈希集合，然后枚举 `arr2` 中每个数字的所有前缀去集合中查询，记录最长的匹配位数。

## 复杂度

- 时间：O((n + m) log V)
- 空间：O(n log V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
