# 1544. Make The String Great（GAS 版）

[LeetCode](https://leetcode.com/problems/make-the-string-great/)

## 思路

用栈扫描：当前字符与栈顶大小写不同但字母相同时弹出栈顶，否则入栈。

## GAS 要点

- 大小写差异恰好是 ASCII 差 32，用绝对值为 32 判断即可。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
