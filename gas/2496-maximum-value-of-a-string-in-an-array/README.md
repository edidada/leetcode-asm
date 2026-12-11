# 2496. Maximum Value of a String in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-of-a-string-in-an-array/)

## 思路

对每个字符串先求长度。若所有字符都是数字，则把它解析成整数作为值；否则值就是长度。取所有字符串中的最大值。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

