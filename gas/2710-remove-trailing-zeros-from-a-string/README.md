# 2710. Remove Trailing Zeros From a String（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-trailing-zeros-from-a-string/)

## 思路

先求字符串长度，然后从末尾向前检查：只要最后一个字符是 `'0'` 就把它改成 `'\0'` 并缩短长度。至少保留一位，因此 `"0"` 不会被清空。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

