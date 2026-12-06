# 572. Subtree of Another Tree

[LeetCode](https://leetcode.com/problems/subtree-of-another-tree/)

## 思路

对每个结点调用一次结构等价判断，命中即返回，否则递归左右子树。

## 复杂度

- 时间：O(n*m)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
