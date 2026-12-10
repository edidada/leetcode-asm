# 1844. Replace All Digits with Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/replace-all-digits-with-characters/)

## 思路

题目保证偶数下标是字母、奇数下标是数字，把每个数字替换为前一个字母加上该数字。

## GAS 要点

- 原地修改并返回原指针；游标每次前进两个字符。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
