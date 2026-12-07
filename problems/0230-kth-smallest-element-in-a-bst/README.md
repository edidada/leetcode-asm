# 230. Kth Smallest Element in a BST

[LeetCode](https://leetcode.com/problems/kth-smallest-element-in-a-bst/)

## 思路

中序遍历到第 k 个结点即答案，用静态计数器提前终止。

## 复杂度

- 时间：O(h+k)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
