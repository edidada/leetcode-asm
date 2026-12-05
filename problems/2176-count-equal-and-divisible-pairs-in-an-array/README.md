# 2176. Count Equal and Divisible Pairs in an Array

[LeetCode](https://leetcode.com/problems/count-equal-and-divisible-pairs-in-an-array/)

## 思路

直接枚举所有下标对 `i < j`：若 `nums[i] == nums[j]`，再计算 `i * j` 是否能被 `k` 整除，满足则计数加一。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
