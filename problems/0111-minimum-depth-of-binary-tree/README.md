# 111. Minimum Depth of Binary Tree

[LeetCode](https://leetcode.com/problems/minimum-depth-of-binary-tree/)

## 思路

空子树不计入深度：只有一侧存在时取那一侧，两侧都存在时取较小值。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
