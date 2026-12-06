# 1551. Minimum Operations to Make Array Equal

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-equal/)

## 思路

数组元素为 `1, 3, 5, ...`，平均值为 n。每次操作把一个元素加 1、另一个减 1，
所以只需把大于平均值的元素降到 n，操作数为 `n - 1 - 2i`（i 遍历下半部分）之和。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
