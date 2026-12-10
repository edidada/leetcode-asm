# 292. Nim Game（GAS 版）

[LeetCode](https://leetcode.com/problems/nim-game/)

## 思路

n 不是 4 的倍数时先手必胜。

## GAS 要点

- andl \ 后 setne 直接生成 bool。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
