# 94. Binary Tree Inorder Traversal

[LeetCode](https://leetcode.com/problems/binary-tree-inorder-traversal/)

## 思路

递归中序遍历，把访问顺序写进静态缓冲区，用静态计数器累加长度。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
