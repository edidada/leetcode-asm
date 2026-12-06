# 110. Balanced Binary Tree

[LeetCode](https://leetcode.com/problems/balanced-binary-tree/)

## 思路

后序递归返回子树高度，若某处左右高度差超过 1 就返回 -1 作为标记。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
