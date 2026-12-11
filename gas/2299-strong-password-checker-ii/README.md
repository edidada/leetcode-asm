# 2299. Strong Password Checker II（GAS 版）

[LeetCode](https://leetcode.com/problems/strong-password-checker-ii/)

## 思路

一次遍历同时检查：长度至少为 8；至少包含一个小写字母、一个大写字母、一个数字和一个特殊字符（`!@#$%^&*()-+`）；并且不存在两个相邻的相同字符。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

