# 28. Find the Index of the First Occurrence in a String

[LeetCode](https://leetcode.com/problems/find-the-index-of-the-first-occurrence-in-a-string/)

## 思路

以 haystack 每个位置为起点逐字符暴力匹配 needle；needle 为空时按定义返回 0。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
