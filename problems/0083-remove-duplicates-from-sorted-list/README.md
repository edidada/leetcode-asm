# 83. Remove Duplicates from Sorted List

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-sorted-list/)

## 思路

单指针扫描，遇到与后继同值就摘掉后继，否则前进。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
