# 3335. Total Characters in String After Transformations I

[LeetCode](https://leetcode.com/problems/total-characters-in-string-after-transformations-i/)

## 思路

维护 26 个字母的计数。一次变换把所有字母后移一位，其中 `z` 会同时产生 `a` 和 `b`。重复 `t` 次后把 26 个计数求和并对 `1e9+7` 取模。

## 复杂度

- 时间：O(|s| + 26t)
- 空间：O(26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
