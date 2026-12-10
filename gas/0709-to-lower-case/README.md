# 709. To Lower Case（GAS 版）

[LeetCode](https://leetcode.com/problems/to-lower-case/)

## 思路

原地把 'A'..'Z' 转成小写。

## GAS 要点

- addb \, %dl 完成大小写转换。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
