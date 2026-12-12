# 107. Binary Tree Level Order Traversal II

[LeetCode](https://leetcode.com/problems/binary-tree-level-order-traversal-ii/)

## 思路

BFS 自上而下分层收集，结束后把行指针数组与列宽数组整体首尾对调，得到自底向上的层次遍历结果。

## 复杂度

- 时间 O(n)（每个节点访问一次，回溯拷贝按路径长度），空间 O(n) 输出 + O(h) 栈

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
