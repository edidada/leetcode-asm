# 2645. Minimum Additions to Make Valid String

[LeetCode](https://leetcode.com/problems/minimum-additions-to-make-valid-string/)

## 思路

目标串是 `"abc"` 的无限循环，`word` 必须是它的子序列。

- 第一个字符前需要补 `word[0] - 'a'` 个字符；
- 相邻字符之间的偏移 `d = (cur - prev + 3) % 3`，需要补 `(d + 2) % 3` 个字符；
- 最后补 `'c' - word[last]` 个字符。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
