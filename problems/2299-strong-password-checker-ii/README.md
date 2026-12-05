# 2299. Strong Password Checker II

[LeetCode](https://leetcode.com/problems/strong-password-checker-ii/)

## 思路

一次遍历同时检查：长度至少为 8；至少包含一个小写字母、一个大写字母、一个数字和一个特殊字符（`!@#$%^&*()-+`）；并且不存在两个相邻的相同字符。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
