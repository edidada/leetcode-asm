# 809. Expressive Words（GAS 版）

[LeetCode](https://leetcode.com/problems/expressive-words/)

## 思路

把字符串与单词都按“同一字符的连续段”切分：段字符必须一致；S 的段长不能小于单词段长；如果 S 段更长，则长度必须 ≥ 3（否则无法由重复扩展得到）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + Σ|word|)
- 空间：O(1)

