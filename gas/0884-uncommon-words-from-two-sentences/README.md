# 884. Uncommon Words from Two Sentences（GAS 版）

[LeetCode](https://leetcode.com/problems/uncommon-words-from-two-sentences/)

## 思路

把两句话切成词表（指针 + 长度），枚举每个词统计它在整个词表中出现的次数，只出现一次的就是答案，拷入字符池并收集指针。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(W^2 * L)
- 空间：O(W + 总字符数)
