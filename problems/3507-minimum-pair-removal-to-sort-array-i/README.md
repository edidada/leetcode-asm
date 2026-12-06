# 3507. Minimum Pair Removal to Sort Array I

[LeetCode](https://leetcode.com/problems/minimum-pair-removal-to-sort-array-i/)

## 思路

反复模拟：每次挑和最小的相邻对（并列取最左）合并，直到数组非递减，统计操作次数。

## 复杂度

- 时间：O(n^3)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
