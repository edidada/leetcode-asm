# 2273. Find Resultant Array After Removing Anagrams（GAS 版）

[LeetCode](https://leetcode.com/problems/find-resultant-array-after-removing-anagrams/)

## 思路

从左到右扫描单词，为每个单词计算 26 个字母的计数签名。用上一个保留下来的单词
的签名做比较：如果当前单词与它互为异位词，就删除当前单词；否则保留当前单词并
更新签名。返回静态指针数组。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * L)
- 空间：O(n + 26)

