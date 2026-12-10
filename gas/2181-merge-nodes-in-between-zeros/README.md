# 2181. Merge Nodes in Between Zeros（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-nodes-in-between-zeros/)

## 思路

链表以 0 开头、以 0 结尾，每两个 0 之间是一段需要求和的值。跳过开头的 0 后，遍历每个非零段：

1. 累加段内所有值；
2. 把和写回该段的第一个节点；
3. 把该段首节点接到新链表尾部，并把它的 `next` 指向下一个 0 之后的节点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

