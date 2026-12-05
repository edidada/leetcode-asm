# 409. Longest Palindrome

[LeetCode](https://leetcode.com/problems/longest-palindrome/)

## 思路

统计每个字符次数，偶数部分全部可用，若有奇数次数还能放一个中心字符。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
