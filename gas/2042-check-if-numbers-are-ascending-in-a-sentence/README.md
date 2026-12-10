# 2042. Check if Numbers Are Ascending in a Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-numbers-are-ascending-in-a-sentence/)

## 思路

逐个 token 扫描，遇到数字就解析完整数字并检查是否严格大于前一个数字。

## GAS 要点

- 单词跳过整段；数字解析用乘十累加，遇到非数字即结束。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
