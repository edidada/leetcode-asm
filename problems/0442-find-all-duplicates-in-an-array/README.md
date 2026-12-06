# 442. Find All Duplicates in an Array

[LeetCode](https://leetcode.com/problems/find-all-duplicates-in-an-array/)

## 思路

把值 v 映射到下标 v-1 并用符号位打标记，再次遇到已被标记的位置即为重复值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
