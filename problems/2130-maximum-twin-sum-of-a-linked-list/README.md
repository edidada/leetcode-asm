# 2130. Maximum Twin Sum of a Linked List

[LeetCode](https://leetcode.com/problems/maximum-twin-sum-of-a-linked-list/)

## 思路

孪生节点是第 `i` 个和第 `n - 1 - i` 个节点。先把链表中的值复制到数组，再用左右两个指针从两端向中间移动，取所有孪生和的最大值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
