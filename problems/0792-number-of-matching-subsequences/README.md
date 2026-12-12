# 792. Number of Matching Subsequences

[LeetCode](https://leetcode.com/problems/number-of-matching-subsequences/)

## 思路

对每个 `word` 用两个指针：指针 `j` 指向 word 当前字符，在 `s` 中从当前位置向后找相同字符；找得到就双指针同时前进，找不到则不是子序列。

## 复杂度

- 时间：O(Σ|s|·|word|)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。