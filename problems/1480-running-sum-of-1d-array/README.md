# 1480. Running Sum of 1d Array

[LeetCode](https://leetcode.com/problems/running-sum-of-1d-array/)

## 思路

原地计算前缀和：每个位置累加前一个位置的结果。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
