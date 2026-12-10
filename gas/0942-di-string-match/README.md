# 942. DI String Match（GAS 版）

[LeetCode](https://leetcode.com/problems/di-string-match/)

## 思路

维护可用最小值与最大值：遇到 I 取最小值，遇到 D 取最大值，最后一个数字自然落在中间。

## GAS 要点

- 'I' 用 ASCII 73 比较，结果写静态数组。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
