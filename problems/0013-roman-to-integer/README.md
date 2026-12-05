# 13. Roman to Integer

[LeetCode](https://leetcode.com/problems/roman-to-integer/)

## 思路

从左到右扫描，若当前字符值小于下一个字符值则减去，否则加上。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
