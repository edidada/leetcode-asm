# 260. Single Number III

[LeetCode](https://leetcode.com/problems/single-number-iii/)

## 思路

全体异或得到两个孤立数的异或值，取最低有效位把数组分成两组再分别异或。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
