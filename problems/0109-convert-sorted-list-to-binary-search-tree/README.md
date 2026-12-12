# 109. Convert Sorted List to Binary Search Tree

[LeetCode](https://leetcode.com/problems/convert-sorted-list-to-binary-search-tree/)

## 思路

按长度递归取中点。`build(head, len)` 取 `mid = len/2` 作为根下标，先递归建左子树 `build(head, mid)`，再从 `head` 走 `mid` 步取到根节点，最后递归右子树 `build(midNode->next, len-mid-1)`，天然平衡。

## 复杂度

- 时间 O(n) 至 O(n·h)，空间 O(h) 递归栈或 O(|t|) DP

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
