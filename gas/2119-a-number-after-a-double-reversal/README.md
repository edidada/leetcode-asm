# 2119. A Number After a Double Reversal（GAS 版）

[LeetCode](https://leetcode.com/problems/a-number-after-a-double-reversal/)

## 思路

反转两次能否还原只取决于末尾是否为 0（0 本身除外）。

## GAS 要点

- 取个位判断即可，无需真的反转。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
