# 21. Merge Two Sorted Lists

[LeetCode](https://leetcode.com/problems/merge-two-sorted-lists/)

## 思路

在栈上建立哑结点，用尾指针依次挂接两个链表中较小的结点。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
