# 2186. Minimum Number of Steps to Make Two Strings Anagram II

[LeetCode](https://leetcode.com/problems/minimum-number-of-steps-to-make-two-strings-anagram-ii/)

## 思路

分别统计两个字符串中每个字母的出现次数，得到每个字母的频次差。对于某个字母，如果 `s` 中比 `t` 中多 `d` 个，就必须从 `s` 删除 `d` 个；反之从 `t` 删除。所有字母的绝对差之和就是最少操作次数。

## 复杂度

- 时间：O(|s| + |t| + 26)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
