# 2828. Check if a String Is an Acronym of Words（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-a-string-is-an-acronym-of-words/)

## 思路

缩写长度必须等于单词个数。逐位比较：`s[i]` 必须等于 `words[i]` 的第一个字符。全部满足则为缩写。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

