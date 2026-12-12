# 3090. Maximum Length Substring With Two Occurrences（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-length-substring-with-two-occurrences/)

## 思路

维护一个滑动窗口和每个字符的出现次数。右端点不断右移，若某个字符出现次数超过 2，就移动左端点直到窗口合法。过程中记录窗口的最大长度。

## GAS 要点

- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个计数器）

