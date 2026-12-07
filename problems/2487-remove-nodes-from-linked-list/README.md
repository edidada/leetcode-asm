# 2487. Remove Nodes From Linked List

[LeetCode](https://leetcode.com/problems/remove-nodes-from-linked-list/)

## 思路

一个节点被删除，当且仅当它右侧存在严格更大的值。先把链表反转，此时问题变成
“保留不小于已见最大值的节点”。扫描并重新串接满足条件的节点，最后再反转一次
恢复原顺序。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
