# 1721. Swapping Nodes in a Linked List

[LeetCode](https://leetcode.com/problems/swapping-nodes-in-a-linked-list/)

## 思路

1. 从表头走 `k - 1` 步，得到正数第 `k` 个节点；
2. 遍历链表得到长度 `n`；
3. 再从表头走 `n - k` 步，得到倒数第 `k` 个节点；
4. 交换两个节点中的 `val`。

题目只要求交换值，因此不需要调整指针。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
