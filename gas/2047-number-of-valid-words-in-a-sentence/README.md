# 2047. Number of Valid Words in a Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-valid-words-in-a-sentence/)

## 思路

按空格切分单词并逐字符校验：不含数字、最多一个连字符且两侧为字母、最多一个标点且在末尾。

## GAS 要点

- 非法单词整段跳过；单词结束（空格或结尾）时结算计数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
