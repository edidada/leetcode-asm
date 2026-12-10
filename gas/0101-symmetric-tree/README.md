# 101. Symmetric Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/symmetric-tree/)

## 思路

拆出左右子树后按镜像规则递归比较。

## GAS 要点

- 递归调用前 subq $8, %rsp 维持 16 字节栈对齐。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
