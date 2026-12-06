# 2609. Find the Longest Balanced Substring of a Binary String

[LeetCode](https://leetcode.com/problems/find-the-longest-balanced-substring-of-a-binary-string/)

## 思路

扫描每段 0 后接 1 的连续区间，候选长度为 2*min(零个数, 一个数)。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
