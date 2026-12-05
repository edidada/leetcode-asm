# 2331. Evaluate Boolean Binary Tree

[LeetCode](https://leetcode.com/problems/evaluate-boolean-binary-tree/)

## 思路

递归求值：叶子节点的值 0/1 就是结果；值为 2 的节点对左右子树做逻辑或，值为 3 的节点做逻辑与。利用短路求值可以省略不必要的递归调用。

## 复杂度

- 时间：O(n)
- 空间：O(h)，递归栈深度为树高

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
