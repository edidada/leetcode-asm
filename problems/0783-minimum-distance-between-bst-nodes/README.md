# 783. Minimum Distance Between BST Nodes

[LeetCode](https://leetcode.com/problems/minimum-distance-between-bst-nodes/)

## 思路

BST 的中序遍历是升序序列，最小差值一定出现在相邻两个节点之间。遍历时用静态变量记录上一个值，逐步更新最小值。

## 复杂度

- 时间 O(n)，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
