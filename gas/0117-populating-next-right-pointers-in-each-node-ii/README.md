# 117. Populating Next Right Pointers in Each Node II

[LeetCode](https://leetcode.com/problems/populating-next-right-pointers-in-each-node-ii/)

## 思路

与 116 相同的分层 BFS，只是不假设完全二叉树：子节点是否为空都要判，非空才入队，`next` 仍按同层顺序串联，天然跳过缺失的兄弟位置。

## 复杂度

- 时间 O(n)，空间 O(n) 队列（另含 struct Node.next 原地写入）

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
