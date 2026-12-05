# 617. Merge Two Binary Trees

[LeetCode](https://leetcode.com/problems/merge-two-binary-trees/)

## 思路

两个结点都存在时值相加并递归合并左右子树，否则返回非空的一边。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
