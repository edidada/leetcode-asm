# 3136. Valid Word（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-word/)

## 思路

遍历单词，同时检查：长度至少为 3；每个字符必须是字母或数字；至少出现一个元音（`a/e/i/o/u`，不区分大小写）和至少一个辅音（字母中除元音外的字符）。任一条件不满足返回 `false`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

