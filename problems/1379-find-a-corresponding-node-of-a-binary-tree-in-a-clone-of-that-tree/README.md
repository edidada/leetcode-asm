# 1379. Find a Corresponding Node of a Binary Tree in a Clone of That Tree

[LeetCode](https://leetcode.com/problems/find-a-corresponding-node-of-a-binary-tree-in-a-clone-of-that-tree/)

## 思路

克隆树与原树结构完全相同，因此只需在克隆树中寻找值等于 `target->val` 的节点。
使用静态数组作为显式栈进行迭代 DFS，避免递归调用。
找到后直接返回该克隆节点指针。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
