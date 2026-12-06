# 1492. The kth Factor of n

[LeetCode](https://leetcode.com/problems/the-kth-factor-of-n/)

## 思路

从 1 到 n 依次检查能否整除 n，计数到第 k 个因子时返回该因子，否则返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
