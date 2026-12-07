# 144. Binary Tree Preorder Traversal

[LeetCode](https://leetcode.com/problems/binary-tree-preorder-traversal/)

## 思路

递归先访问根，再左子树、右子树，结果写入静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
