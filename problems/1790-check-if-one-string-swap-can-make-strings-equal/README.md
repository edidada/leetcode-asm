# 1790. Check if One String Swap Can Make Strings Equal

[LeetCode](https://leetcode.com/problems/check-if-one-string-swap-can-make-strings-equal/)

## 思路

同时遍历两个字符串，记录所有不匹配的位置。若不匹配位置为 0 个，已经相等；若恰好为 2 个，则检查 `s1[i] == s2[j]` 且 `s1[j] == s2[i]`，满足时可以交换一次；其他情况都不行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
