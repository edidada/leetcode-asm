# 567. Permutation in String

[LeetCode](https://leetcode.com/problems/permutation-in-string/)

## 思路

统计 `s1` 的字符计数，在 `s2` 上用定长窗口滑动，每步加入右边字符、移除左边字符，比较 26 个计数是否完全一致。

## 复杂度

- 时间：O(26 × n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。