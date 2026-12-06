# 1513. Number of Substrings With Only 1s

[LeetCode](https://leetcode.com/problems/number-of-substrings-with-only-1s/)

## 思路

每一段长度为 L 的连续 1 能贡献 `L*(L+1)/2` 个全 1 子串。逐段累加，
最后对 1e9+7 取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
