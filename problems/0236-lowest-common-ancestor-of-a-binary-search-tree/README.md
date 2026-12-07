# 236. Lowest Common Ancestor of a Binary Search Tree

[LeetCode](https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/)

## 思路

利用 BST 有序性向下走：两值都小走左，都大走右，分叉处即答案。

## 复杂度

- 时间：O(h)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
