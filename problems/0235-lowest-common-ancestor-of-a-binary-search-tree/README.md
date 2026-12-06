# 235. Lowest Common Ancestor of a Binary Search Tree

[LeetCode](https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-search-tree/)

## 思路

利用 BST 有序性迭代下降：两结点都更小就往左，都更大就往右，否则当前结点即答案。

## 复杂度

- 时间：O(h)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
