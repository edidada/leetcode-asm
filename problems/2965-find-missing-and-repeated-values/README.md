# 2965. Find Missing and Repeated Values

[LeetCode](https://leetcode.com/problems/find-missing-and-repeated-values/)

## 思路

`n x n` 的网格本应恰好包含 `1..n²`。用计数数组统计每个数字出现次数：次数为 2 的是重复值，次数为 0 的是缺失值。按 `[repeated, missing]` 的顺序返回，结果放在静态数组中。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
