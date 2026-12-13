# 701. Insert into a Binary Search Tree

[LeetCode](https://leetcode.com/problems/insert-into-a-binary-search-tree/)

## 思路

按 BST 性质递归下探：小于当前节点走左子树，大于走右子树，遇到空指针时从静态节点池分配节点挂上。

## 复杂度

- 时间 O(h)，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
