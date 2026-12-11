# 2264. Largest 3-Same-Digit Number in String（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-3-same-digit-number-in-string/)

## 思路

遍历所有长度为 3 的子串，检查三个字符是否相同；相同则用其数字值更新最大值。最后把最大值格式化为 3 个相同字符的字符串，若不存在则返回空字符串。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

