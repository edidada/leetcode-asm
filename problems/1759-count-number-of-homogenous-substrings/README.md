# 1759. Count Number of Homogenous Substrings

[LeetCode](https://leetcode.com/problems/count-number-of-homogenous-substrings/)

## 思路

同构子串必须完全由同一个字符组成。扫描字符串，统计每一段连续相同字符的长度 `L`，
该段能贡献 `L * (L + 1) / 2` 个同构子串。所有贡献累加并对 `1e9 + 7` 取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
