# 2027. Minimum Moves to Convert String

[LeetCode](https://leetcode.com/problems/minimum-moves-to-convert-string/)

## 思路

贪心扫描：每当遇到 `'X'`，一次操作必然要覆盖它，而这次操作可以同时把
后面两个字符也变成 `'O'`，所以直接跳过 3 个位置；否则跳过 1 个位置。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
