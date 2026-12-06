# 205. Isomorphic Strings

[LeetCode](https://leetcode.com/problems/isomorphic-strings/)

## 思路

双向映射表：s 的字符只能固定映射到 t 的同一字符，反之亦然。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
