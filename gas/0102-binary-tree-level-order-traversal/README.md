# 102. Binary Tree Level Order Traversal

[LeetCode](https://leetcode.com/problems/binary-tree-level-order-traversal/)

## 思路

BFS 分层遍历。用两个静态节点指针队列交替作为当前层与下一层，逐个把当前层节点的值写入 `malloc` 出来的行数组，同时把非空子节点压入下一层队列，最后交换两个队列。

## 复杂度

- 时间 O(n)（每个节点访问一次，回溯拷贝按路径长度），空间 O(n) 输出 + O(h) 栈

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
