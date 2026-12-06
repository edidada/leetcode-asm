# 1794. Count Pairs of Equal Substrings With Minimum Difference

[LeetCode](https://leetcode.com/problems/count-pairs-of-equal-substrings-with-minimum-difference/)

## 思路

要最小化 `j - a`，长度大于 1 的相等子串总能截短成单字符，因此只需考虑长度为 1 的子串。
对每个字符 `c`，取它在 `firstString` 中第一次出现的位置作为 `j`，取它在 `secondString`
中最后一次出现的位置作为 `a`，差值 `j - a` 最小。在所有公共字符中统计最小差值出现的次数。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
