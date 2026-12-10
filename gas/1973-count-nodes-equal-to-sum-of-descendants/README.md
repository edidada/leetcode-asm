# 1973. Count Nodes Equal to Sum of Descendants（GAS 版）

[LeetCode](https://leetcode.com/problems/count-nodes-equal-to-sum-of-descendants/)

## 思路

后序遍历递归返回子树和，若当前值等于左右子树和之和则计数加一。

## GAS 要点

- 计数放在静态变量；空树返回 0；结点偏移为 val 0、left 8、right 16。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
