# 1123. Lowest Common Ancestor of Deepest Leaves（GAS 版）

[LeetCode](https://leetcode.com/problems/lowest-common-ancestor-of-deepest-leaves/)

## 思路

一次后序遍历同时带回两个信息：子树里最深叶子的深度、这些最深叶子的最近公共祖先。

- 空节点：深度 0，无答案；
- 左深大于右深：答案是左子树的答案，深度 +1；
- 右深大于左深：答案是右子树的答案，深度 +1；
- 两侧一样深：最深叶子分布在两边，公共祖先就是当前节点。

根节点返回的答案即结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。