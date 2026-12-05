# 559. Maximum Depth of N-ary Tree

[LeetCode](https://leetcode.com/problems/maximum-depth-of-n-ary-tree/)

## 思路

递归求所有子树的最大深度，返回 1 + max。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
