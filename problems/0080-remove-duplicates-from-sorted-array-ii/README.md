# 80. Remove Duplicates from Sorted Array II

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-sorted-array-ii/)

## 思路

双指针原地保留，每段相同元素最多写入两次。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
