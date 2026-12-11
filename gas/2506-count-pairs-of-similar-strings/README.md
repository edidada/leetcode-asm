# 2506. Count Pairs Of Similar Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-pairs-of-similar-strings/)

## 思路

两个字符串相似，当且仅当它们包含的字母集合（去重后）相同。用一个 26 位掩码表示每个单词的字母集合，然后用双重循环统计掩码相同的无序对 `(i, j)`（`i < j`）。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² + 总字符数)
- 空间：O(n)

