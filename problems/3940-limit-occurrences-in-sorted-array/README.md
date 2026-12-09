# 3940. Limit Occurrences in Sorted Array

[LeetCode](https://leetcode.com/problems/limit-occurrences-in-sorted-array/)

## 思路

利用已排序特性一次扫描：与前一元素不同就重置计数，否则累加；计数未达 `k` 才写入结果，最后设置 `*returnSize`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
