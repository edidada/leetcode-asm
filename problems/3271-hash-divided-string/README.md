# 3271. Hash Divided String

[LeetCode](https://leetcode.com/problems/hash-divided-string/)

## 思路

长度 n 保证被 k 整除。逐块累加块内字符相对 `'a'` 的数值，对 26 取模后
再加回 `'a'`，写入静态结果缓冲区；块数即结果串长度。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
