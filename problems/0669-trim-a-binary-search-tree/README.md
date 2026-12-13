# 669. Trim a Binary Search Tree

[LeetCode](https://leetcode.com/problems/trim-a-binary-search-tree/)

## 思路

利用 BST 有序性：

- 节点值小于 `low`：该节点和左子树全部出界，答案只能是其右子树修剪后的结果
- 节点值大于 `high`：该节点和右子树全部出界，答案只能是其左子树修剪后的结果
- 落在 `[low, high]`：保留该节点，递归修剪左右孩子

越界下滑用循环实现，避免无谓的递归深度。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
