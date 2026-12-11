# 2331. Evaluate Boolean Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/evaluate-boolean-binary-tree/)

## 思路

递归求值：叶子节点的值 0/1 就是结果；值为 2 的节点对左右子树做逻辑或，值为 3 的节点做逻辑与。利用短路求值可以省略不必要的递归调用。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)，递归栈深度为树高

