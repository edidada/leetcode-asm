# 1669. Merge In Between Linked Lists

[LeetCode](https://leetcode.com/problems/merge-in-between-linked-lists/)

## 思路

在 `list1` 中找到两个关键节点：

- `prev`：下标为 `a - 1` 的节点；
- `after`：下标为 `b + 1` 的节点。

把 `prev->next` 指向 `list2` 的头节点，再找到 `list2` 的尾节点，把它的 `next` 指向 `after`，即完成拼接。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
