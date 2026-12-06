# 2063. Vowels of All Substrings

[LeetCode](https://leetcode.com/problems/vowels-of-all-substrings/)

## 思路

枚举每个位置而不是枚举所有子串。下标 i 处的元音会被包含在 `(i + 1) × (n - i)` 个子串中（左端点有 i+1 种，右端点有 n-i 种），把这些贡献全部相加即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
