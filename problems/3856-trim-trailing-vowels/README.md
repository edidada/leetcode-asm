# 3856. Trim Trailing Vowels

[LeetCode](https://leetcode.com/problems/trim-trailing-vowels/)

## 思路

先求长度，再从末尾逐字符检查是否元音：是就把该位写成 `\0` 并继续左移，遇到辅音立即结束，原地截断返回。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
