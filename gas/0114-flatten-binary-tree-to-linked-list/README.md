# 114. Flatten Binary Tree to Linked List

[LeetCode](https://leetcode.com/problems/flatten-binary-tree-to-linked-list/)

## 思路

后序递归返回子树展开后的尾节点。若存在左子树：左尾的 `right` 接到原右子树，根的 `right` 改为原左子树，`left` 清空；返回尾节点优先取右尾，其次左尾，否则就是自己。

## 复杂度

- 时间 O(n) 至 O(n·h)，空间 O(h) 递归栈或 O(|t|) DP

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
