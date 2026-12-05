# 226. Invert Binary Tree

[LeetCode](https://leetcode.com/problems/invert-binary-tree/)

## 思路

递归交换每个结点的左右子树，并返回根结点。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
