# 1863. Sum of All Subset XOR Totals

[LeetCode](https://leetcode.com/problems/sum-of-all-subset-xor-totals/)

## 思路

对任意一个二进制位，如果所有元素的该位按位或为 1，则在一半的子集中该位会出现奇数次，对总和的贡献为 `2^(n-1)`。因此所有子集异或值之和等于所有元素的按位或乘以 `2^(n-1)`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
