# 1790. Check if One String Swap Can Make Strings Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-one-string-swap-can-make-strings-equal/)

## 思路

记录不匹配位置：0 个直接成功，恰好 2 个时检查两个字符是否交叉相等。

## GAS 要点

- 扫描时遇到长度不同（一方先结束）立即判否；末尾再校验字符交叉相等。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
