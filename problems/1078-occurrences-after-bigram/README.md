# 1078. Occurrences After Bigram

[LeetCode](https://leetcode.com/problems/occurrences-after-bigram/)

## 思路

把 text 切成词表，枚举每个位置 i，若第 i 个词等于 first、第 i+1 个等于 second，就把第 i+2 个词拷入字符池作为答案。

## 复杂度

- 时间：O(n * L)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
