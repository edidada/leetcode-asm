# 108. Convert Sorted Array to Binary Search Tree

[LeetCode](https://leetcode.com/problems/convert-sorted-array-to-binary-search-tree/)

## 思路

取中点作为根，递归构造左右子树，天然保证高度平衡；结点来自静态对象池。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
