# 137. Single Number II

[LeetCode](https://leetcode.com/problems/single-number-ii/)

## 思路

统计 32 个二进制位上 1 的个数，对 3 取模后为 1 的位组成唯一元素。

## 复杂度

- 时间：O(32n)
- 空间：O(32)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
