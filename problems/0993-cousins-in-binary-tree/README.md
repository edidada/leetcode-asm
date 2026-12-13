# 993. Cousins in Binary Tree

[LeetCode](https://leetcode.com/problems/cousins-in-binary-tree/)

## 思路

逐层 BFS，队列里同时保存节点指针和它的父节点指针。层号随层结束递增。找到 `x`、`y` 后比较：深度必须相同，且父节点必须不同（兄弟节点不算堂兄弟）。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
