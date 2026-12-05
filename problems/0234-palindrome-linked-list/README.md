# 234. Palindrome Linked List

[LeetCode](https://leetcode.com/problems/palindrome-linked-list/)

## 思路

把链表值复制到静态数组，再用双指针判断回文。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
