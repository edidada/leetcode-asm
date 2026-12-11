# 2942. Find Words Containing Character（GAS 版）

[LeetCode](https://leetcode.com/problems/find-words-containing-character/)

## 思路

依次检查每个单词的每个字符，一旦发现等于目标字符 `x`，就记录该单词的下标并跳到下一个单词。结果存放在静态数组中，并通过 `returnSize` 返回数量。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(所有单词字符总数)
- 空间：O(结果数量)

