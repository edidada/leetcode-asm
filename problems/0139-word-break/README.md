# 139. Word Break

[LeetCode](https://leetcode.com/problems/word-break/)

## 思路

设 dp[i] 表示前缀 s[0..i) 可切分，逐个单词检查 dp[i-len] 且后缀匹配。

## 复杂度

- 时间：O(n * m * L)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
