# 104. Maximum Depth of Binary Tree

[LeetCode](https://leetcode.com/problems/maximum-depth-of-binary-tree/)

## 思路

递归计算左右子树深度，返回 1 + max(left, right)。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
