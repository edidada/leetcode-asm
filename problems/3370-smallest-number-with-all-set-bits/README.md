# 3370. Smallest Number With All Set Bits

[LeetCode](https://leetcode.com/problems/smallest-number-with-all-set-bits/)

## 思路

统计 n 的二进制位数 bits，满足条件的数是低 bits 位全为 1 的掩码，
即 `2^bits - 1`。逐位左移并补 1 即可构造。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
