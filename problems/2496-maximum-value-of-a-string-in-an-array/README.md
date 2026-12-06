# 2496. Maximum Value of a String in an Array

[LeetCode](https://leetcode.com/problems/maximum-value-of-a-string-in-an-array/)

## 思路

对每个字符串先求长度。若所有字符都是数字，则把它解析成整数作为值；否则值就是长度。取所有字符串中的最大值。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
