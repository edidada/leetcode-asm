# 2559. Count Vowel Strings in Ranges（GAS 版）

[LeetCode](https://leetcode.com/problems/count-vowel-strings-in-ranges/)

## 思路

先预处理前缀和 `pref`：`pref[i]` 表示前 `i` 个单词中“首尾都是元音”的单词数量。对每个查询区间 `[l, r]`，答案就是 `pref[r + 1] - pref[l]`。

元音判断用 26 字节查找表，避免反复比较。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(单词总长度 + 查询数)
- 空间：O(wordsSize)

