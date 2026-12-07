# 3042. Count Prefix and Suffix Pairs I

[LeetCode](https://leetcode.com/problems/count-prefix-and-suffix-pairs-i/)

## 思路

暴力枚举所有下标对 `(i, j)` 且 `i < j`，判断 `words[i]` 是否同时是 `words[j]` 的前缀和后缀：先比较长度，再逐字符比较前缀与末尾对应位置。

## 复杂度

- 时间：O(n² × L)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
