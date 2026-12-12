# 78. Subsets

[LeetCode](https://leetcode.com/problems/subsets/)

## 思路

位掩码枚举：mask 从 0 到 2^n-1，第 i 位为 1 就把 nums[i] 放进当前子集，直接写静态缓冲并记列宽。不做递归。

## 复杂度

- 时间 O(n·2^n)，空间 O(n·2^n) 输出

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
