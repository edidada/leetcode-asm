# 89. Gray Code

[LeetCode](https://leetcode.com/problems/gray-code/)

## 思路

第 i 个格雷码等于 i 异或 (i >> 1)，长度为 2^n。

## 复杂度

- 时间：O(2^n)
- 空间：O(2^n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
