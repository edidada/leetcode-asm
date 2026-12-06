# 101. Symmetric Tree

[LeetCode](https://leetcode.com/problems/symmetric-tree/)

## 思路

把树拆成左右两棵子树，用镜像规则递归比较：左的左对应右的右，左的右对应右的左。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
