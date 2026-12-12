# 2937. Make Three Strings Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/make-three-strings-equal/)

## 思路

只能删后缀，所以三串能变得相同当且仅当有非空公共前缀。设公共前缀长为 l，答案就是 `len1 + len2 + len3 - 3*l`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
