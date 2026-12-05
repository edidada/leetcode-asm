# 693. Binary Number with Alternating Bits

[LeetCode](https://leetcode.com/problems/binary-number-with-alternating-bits/)

## 思路

x = n ^ (n >> 1)，若 x 的二进制全为 1，则原数位交替。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
