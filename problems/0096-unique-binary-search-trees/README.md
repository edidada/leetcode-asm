# 96. Unique Binary Search Trees

[LeetCode](https://leetcode.com/problems/unique-binary-search-trees/)

## 思路

卡特兰数 DP：以每个值作根，左右子树的方案数相乘后求和。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
