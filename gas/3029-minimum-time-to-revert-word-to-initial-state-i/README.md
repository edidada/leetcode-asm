# 3029. Minimum Time to Revert Word to Initial State I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-to-revert-word-to-initial-state-i/)

## 思路

第 `t` 秒后，原字符串剩下后缀 `word[t*k..]`。只要这段后缀与 `word` 的同长度前缀相同，就可以通过追加合适的字符复原。若 `t*k >= n`，则原字符已全部被移除，一定可以复原。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 / k)
- 空间：O(1)

