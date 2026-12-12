# 3083. Existence of a Substring in a String and Its Reverse（GAS 版）

[LeetCode](https://leetcode.com/problems/existence-of-a-substring-in-a-string-and-its-reverse/)

## 思路

建立一个 26 x 26 的布尔表，记录所有长度为 2 的子串。遍历字符串时先记录当前子串，再检查它的反转是否已经出现；若出现则说明条件成立。长度为 1 的字符串没有长度 2 的子串，返回 false。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

