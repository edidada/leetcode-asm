# 2645. Minimum Additions to Make Valid String（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-additions-to-make-valid-string/)

## 思路

目标串是 `"abc"` 的无限循环，`word` 必须是它的子序列。

- 第一个字符前需要补 `word[0] - 'a'` 个字符；
- 相邻字符之间的偏移 `d = (cur - prev + 3) % 3`，需要补 `(d + 2) % 3` 个字符；
- 最后补 `'c' - word[last]` 个字符。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

