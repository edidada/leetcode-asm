# 2181. Merge Nodes in Between Zeros

[LeetCode](https://leetcode.com/problems/merge-nodes-in-between-zeros/)

## 思路

链表以 0 开头、以 0 结尾，每两个 0 之间是一段需要求和的值。跳过开头的 0 后，遍历每个非零段：

1. 累加段内所有值；
2. 把和写回该段的第一个节点；
3. 把该段首节点接到新链表尾部，并把它的 `next` 指向下一个 0 之后的节点。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
