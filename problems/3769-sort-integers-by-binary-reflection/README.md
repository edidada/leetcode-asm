# 3769. Sort Integers by Binary Reflection

[LeetCode](https://leetcode.com/problems/sort-integers-by-binary-reflection/)

## 思路

对每个数逐位取二进制并逆序累加成反射值，再以 `(反射值, 原值)` 为键插入排序（`n <= 100`）。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
