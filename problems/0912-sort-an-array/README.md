# 912. Sort an Array

[LeetCode](https://leetcode.com/problems/sort-an-array/)

## 思路

原地堆排序：先建大顶堆，再反复把堆顶交换到末尾并下沉。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
