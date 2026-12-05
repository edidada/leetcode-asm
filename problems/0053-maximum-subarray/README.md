# 53. Maximum Subarray

[LeetCode](https://leetcode.com/problems/maximum-subarray/)

## 思路

Kadane 算法，用 cmov 计算 cur = max(x, cur + x) 和全局最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
