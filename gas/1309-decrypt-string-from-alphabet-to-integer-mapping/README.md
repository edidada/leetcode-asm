# 1309. Decrypt String from Alphabet to Integer Mapping（GAS 版）

[LeetCode](https://leetcode.com/problems/decrypt-string-from-alphabet-to-integer-mapping/)

## 思路

若后两位构成数字加井号则取两位，否则取一位，数字 1..26 映射到 a..z。

## GAS 要点

- 先探测 i+1 与 i+2 再决定步进 1 还是 3；输出末尾补 0。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
