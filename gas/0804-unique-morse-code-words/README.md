# 804. Unique Morse Code Words（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-morse-code-words/)

## 思路

查表把每个单词逐字母译成摩斯串，得到的串依次与已收录的串比较，未出现过就追加并计数，最终计数即不同变换数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sum of code lengths * distinct)
- 空间：O(total chars)

