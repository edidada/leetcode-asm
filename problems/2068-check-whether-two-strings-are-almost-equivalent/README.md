# 2068. Check Whether Two Strings are Almost Equivalent

[LeetCode](https://leetcode.com/problems/check-whether-two-strings-are-almost-equivalent/)

## 思路

用长度 26 的差值数组：扫描 `word1` 时计数加一，扫描 `word2` 时计数减一。
最后检查每个字母的差值绝对值是否都不超过 3。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
