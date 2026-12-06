# 1089. Duplicate Zeros

[LeetCode](https://leetcode.com/problems/duplicate-zeros/)

## 思路

先统计零的个数得到虚拟写指针，再从后往前搬运，遇到零就额外补一个零并跳过越界写。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
