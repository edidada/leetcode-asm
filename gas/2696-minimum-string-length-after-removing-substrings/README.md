# 2696. Minimum String Length After Removing Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-string-length-after-removing-substrings/)

## 思路

用栈保存尚未被消除的字符。逐个扫描字符：若当前字符与栈顶能组成 "AB" 或 "CD"，就弹出栈顶；否则把当前字符入栈。最终栈中字符数量即为最小长度。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

