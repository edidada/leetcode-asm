# 91. Decode Ways（GAS 版）

[LeetCode](https://leetcode.com/problems/decode-ways/)

## 思路

两变量滚动 DP：单独解码当前位，或与前一位组成 10..26。

## GAS 要点

- 字符比较统一用 ASCII 数值 48/49/50/54，避免字符常量写法差异。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
