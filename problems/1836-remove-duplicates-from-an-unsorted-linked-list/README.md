# 1836. Remove Duplicates From an Unsorted Linked List

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-an-unsorted-linked-list/)

## 思路

第一遍遍历统计每个值出现的次数；第二遍遍历只保留出现次数为 1 的节点。删除时维护 `prev`，把 `prev->next` 指向当前节点的下一个节点，同时正确处理需要删除头节点的情况。

## 复杂度

- 时间：O(n)
- 空间：O(V)，V 为不同值的范围

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
