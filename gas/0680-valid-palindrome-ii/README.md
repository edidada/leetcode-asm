# 680. Valid Palindrome II

[LeetCode](https://leetcode.com/problems/valid-palindrome-ii/)

## 思路

双指针向中间收缩，第一次遇到不等时，分别尝试删掉左字符或右字符，再判断剩余串是否回文。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
