# 1025. Divisor Game（GAS 版）

[LeetCode](https://leetcode.com/problems/divisor-game/)

## 思路

偶数必胜、奇数必败。

## GAS 要点

- testl \ + sete 一行完成判定。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
