# 69. Sqrt(x)

[LeetCode](https://leetcode.com/problems/sqrtx/)

## 思路

二分查找最大的 r，使 r*r <= x；平方使用 64 位寄存器避免溢出。

## 复杂度

- 时间：O(log x)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
