# 700. Search in a Binary Search Tree

[LeetCode](https://leetcode.com/problems/search-in-a-binary-search-tree/)

## 思路

BST 的查找就是沿唯一路径下滑：目标小于当前值走左孩子，大于走右孩子，相等即命中；走到空说明不存在。用循环实现，不需要递归。

## 复杂度

- 时间：O(h)，平均 O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
