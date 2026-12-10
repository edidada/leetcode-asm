# 1047. Remove All Adjacent Duplicates In String（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-all-adjacent-duplicates-in-string/)

## 思路

结果缓冲区当栈：与栈顶相同就弹出，否则压栈。

## GAS 要点

- 栈顶用 decl 后的下标读取，最后补终止符。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
