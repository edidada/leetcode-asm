# 1051. Height Checker

[LeetCode](https://leetcode.com/problems/height-checker/)

## 思路

身高范围 1..100，用计数排序得到有序序列，再与原数组逐位比较统计错位个数。

## 复杂度

- 时间：O(n + 100)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
