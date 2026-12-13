# 700. Search in a Binary Search Tree

[LeetCode](https://leetcode.com/problems/search-in-a-binary-search-tree/)

## 思路

利用 BST 有序性迭代下探：小于当前节点走左子树，大于走右子树，相等即命中。

## 复杂度

- 时间 O(h)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
