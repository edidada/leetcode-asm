# 647. Palindromic Substrings

[LeetCode](https://leetcode.com/problems/palindromic-substrings/)

## 思路

回文串由中心决定：长度 n 的串共有 `2n-1` 个中心（n 个单字符中心 + n-1 个双字符间隙）。对每个中心向两侧扩展，字符相等就计数并继续，不等或越界即停。所有中心的计数之和即答案。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。