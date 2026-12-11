# 2490. Circular Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/circular-sentence/)

## 思路

一次遍历：遇到空格时，比较空格前一个字符与空格后一个字符是否相同；同时记录字符串首字符和最后一个非空格字符。遍历结束后要求首字符等于末字符。任一条件不满足即返回 `false`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

