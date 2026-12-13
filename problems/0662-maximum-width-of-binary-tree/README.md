# 662. Maximum Width of Binary Tree

[LeetCode](https://leetcode.com/problems/maximum-width-of-binary-tree/)

## 思路

宽度只由每层最左和最右节点的位置决定。把二叉树看成完全二叉树，根下标 0，左孩子 `2i`、右孩子 `2i+1`。层序 BFS 时队列里同时存节点指针和下标；每层取首尾下标之差加一即为该层宽度，取最大值。

每层开始先把下标整体减去本层首元素（下标相对化），否则深树的下标会指数增长溢出。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
