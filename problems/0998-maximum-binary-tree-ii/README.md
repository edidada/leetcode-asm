# 998. Maximum Binary Tree II

[LeetCode](https://leetcode.com/problems/maximum-binary-tree-ii/)

## 思路

`val` 是追加到数组末尾的新元素：若 `val` 大于根值，则新节点成为根，原树整体作为它的左子树；否则沿右子树递归（右子树对应原数组的后半段），找到第一个小于 `val` 的位置或空位插入。

## 复杂度

- 时间 O(h)，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
