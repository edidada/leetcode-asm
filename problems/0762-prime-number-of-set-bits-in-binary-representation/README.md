# 762. Prime Number of Set Bits in Binary Representation

[LeetCode](https://leetcode.com/problems/prime-number-of-set-bits-in-binary-representation/)

## 思路

统计每个数的 1 的个数，用位掩码判断是否为质数（2,3,5,7,11,13,17,19）。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
