# 2330. Valid Palindrome IV

[LeetCode](https://leetcode.com/problems/valid-palindrome-iv/)

## 思路

双指针从两端向中间比较，统计不对称的字符对数。每次操作可以修改任意一个字符，因此只要错配对数不超过 2，就能把字符串变成回文串。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
