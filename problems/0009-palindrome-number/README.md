# 9. Palindrome Number

[LeetCode](https://leetcode.com/problems/palindrome-number/)

## 思路

负数直接返回 false；非负数反转后与原值比较，使用 64 位累加避免溢出。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
