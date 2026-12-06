# 2095. Delete the Middle Node of a Linked List

[LeetCode](https://leetcode.com/problems/delete-the-middle-node-of-a-linked-list/)

## 思路

快慢指针找中点：快指针每次走两步，慢指针每次走一步，并记录慢指针的前驱。快指针到尾部时删除慢指针所指节点（偶数长度时是后一个中点）。单节点链表删除后为空。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
