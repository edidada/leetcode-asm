# 14. Longest Common Prefix

[LeetCode](https://leetcode.com/problems/longest-common-prefix/)

## 思路

以第一个字符串为候选前缀，逐个与后续字符串比较并缩短。

## 复杂度

- 时间：O(S)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
