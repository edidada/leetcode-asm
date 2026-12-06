# 3527. Find the Most Common Response

[LeetCode](https://leetcode.com/problems/find-the-most-common-response/)

## 思路

先按天去重，再用线性表对每个回答累计天数；最后取出现天数最多者，并列时取字典序最小。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
