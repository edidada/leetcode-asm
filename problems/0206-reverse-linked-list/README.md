# 206. Reverse Linked List

[LeetCode](https://leetcode.com/problems/reverse-linked-list/)

## 思路

三指针迭代，把每个结点的 next 指向它的前驱。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
