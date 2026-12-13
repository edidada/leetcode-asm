# 958. Check Completeness of a Binary Tree

[LeetCode](https://leetcode.com/problems/check-completeness-of-a-binary-tree/)

## 思路

层序遍历时把空指针也入队。完全二叉树的性质是：按层序看，所有节点必须连续出现，中间不能出现空位。因此一旦出队遇到空节点，后面若再出现非空节点就说明不完整。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
