# 938. Range Sum of BST

[LeetCode](https://leetcode.com/problems/range-sum-of-bst/)

## 思路

利用 BST 性质剪枝：结点值小于 low 只走右子树，大于 high 只走左子树，否则累加并两侧递归。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
