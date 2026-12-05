# 1351. Count Negative Numbers in a Sorted Matrix

[LeetCode](https://leetcode.com/problems/count-negative-numbers-in-a-sorted-matrix/)

## 思路

遍历矩阵的每个元素，遇到负数就把计数器加一。虽然矩阵行列都有序，但扫描全部格子已足够直观。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
