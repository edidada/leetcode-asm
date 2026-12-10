# 1022. Sum of Root To Leaf Binary Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-root-to-leaf-binary-numbers/)

## 思路

前序递归把路径值左移一位再加当前位，叶子处返回该路径值。

## GAS 要点

- 左子树结果暂存在栈上 8 字节槽，再与右子树相加。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
