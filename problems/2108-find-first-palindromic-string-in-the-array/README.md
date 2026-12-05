# 2108. Find First Palindromic String in the Array

[LeetCode](https://leetcode.com/problems/find-first-palindromic-string-in-the-array/)

## 思路

按数组顺序遍历每个单词，先求出长度，再用左右双指针向中间比较字符。第一个满足回文的单词直接返回；全部检查完后返回静态空字符串。

## 复杂度

- 时间：O(所有单词字符总数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
