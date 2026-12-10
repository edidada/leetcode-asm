# 1678. Goal Parser Interpretation（GAS 版）

[LeetCode](https://leetcode.com/problems/goal-parser-interpretation/)

## 思路

逐字符解析：G 输出 G，左括号后是右括号输出 o，否则输出 al。

## GAS 要点

- 根据左括号后的字符选择步进 2 或 4；结果写静态缓冲区。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
