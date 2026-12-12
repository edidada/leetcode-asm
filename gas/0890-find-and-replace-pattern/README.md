# 890. Find and Replace Pattern（GAS 版）

[LeetCode](https://leetcode.com/problems/find-and-replace-pattern/)

## 思路

对每个单词与 pattern 逐字符建立双向映射：`word→pattern` 与 `pattern→word` 都不能出现冲突；长度不一致直接淘汰。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数 + 256·单词数)
- 空间：O(1)（映射表固定 256）
