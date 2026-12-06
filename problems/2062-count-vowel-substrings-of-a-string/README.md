# 2062. Count Vowel Substrings of a String

[LeetCode](https://leetcode.com/problems/count-vowel-substrings-of-a-string/)

## 思路

枚举所有子串。固定左端点后向右扩展，遇到辅音就停止；用 5 位掩码记录 `a/e/i/o/u` 是否出现，当掩码等于 `0x1F` 时说明五个元音齐全，答案加一。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
