# 3667. Sort Array By Absolute Value

[LeetCode](https://leetcode.com/problems/sort-array-by-absolute-value/)

## 思路

复制到静态缓冲区后按绝对值做插入排序，绝对值相等时保持原相对顺序。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
