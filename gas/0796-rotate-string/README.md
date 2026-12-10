# 796. Rotate String（GAS 版）

[LeetCode](https://leetcode.com/problems/rotate-string/)

## 思路

长度必须相同，枚举位移并用环形下标逐字符比较。

## GAS 要点

- 下标越界时 subl 长度实现环形回绕。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
