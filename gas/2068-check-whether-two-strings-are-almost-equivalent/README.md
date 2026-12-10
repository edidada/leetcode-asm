# 2068. Check Whether Two Strings are Almost Equivalent（GAS 版）

[LeetCode](https://leetcode.com/problems/check-whether-two-strings-are-almost-equivalent/)

## 思路

统计两串的字符频次差，任意字母差值绝对值都不超过 3 即为真。

## GAS 要点

- 差值表放在栈上 128 字节；绝对值用符号掩码技巧。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)
