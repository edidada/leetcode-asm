# 814. Binary Tree Pruning

[LeetCode](https://leetcode.com/problems/binary-tree-pruning/)

## 思路

后序遍历。先把左右子树剪完并写回指针，再判断当前节点：若值为 0 且左右都为空，则整棵子树全是 0，返回 NULL 剪掉；否则保留。

## 复杂度

- 时间 O(n)，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
