# 190. Reverse Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-bits/)

## 思路

循环 32 次，把输入最低位塞进结果低位。

## GAS 要点

- shll/orl 组合逐位拼装，andl \ 取最低位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
