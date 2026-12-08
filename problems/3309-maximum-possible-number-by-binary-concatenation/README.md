# 3309. Maximum Possible Number by Binary Concatenation

[LeetCode](https://leetcode.com/problems/maximum-possible-number-by-binary-concatenation/)

## 思路

数组只有 3 个元素，直接枚举 6 种排列。对每种排列，从左到右把每个数
的二进制表示拼接到结果上：`v = (v << bitlen(x)) | x`，取所有排列的最大值。

## 复杂度

- 时间：O(1)（6 × 3 次操作）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
