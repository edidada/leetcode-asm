# 1704. Determine if String Halves Are Alike

[LeetCode](https://leetcode.com/problems/determine-if-string-halves-are-alike/)

## 思路

先求出字符串长度，把它分成前后两半。分别统计两半中元音字母（`a`、`e`、`i`、`o`、`u` 及其大写形式）的个数，两者相等则返回 `true`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
