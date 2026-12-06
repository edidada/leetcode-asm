# 1745. Palindrome Partitioning IV

[LeetCode](https://leetcode.com/problems/palindrome-partitioning-iv/)

## 思路

1. 用区间 DP 预处理 `table[i][j]`，表示子串 `s[i..j]` 是否为回文：
   `s[i] == s[j]` 且内部子串回文（长度小于 2 时直接成立）。
2. 预处理 `suffix[j] = table[j][n-1]`，表示后缀是否回文。
3. 枚举第一段的结尾 `i` 与第二段的结尾 `j`，若
   `table[0][i-1] && table[i][j-1] && suffix[j]`，则可以切成三个回文串。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
