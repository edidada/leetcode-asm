# 2743. Count Substrings Without Repeating Character（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-without-repeating-character/)

## 思路

维护一个不含重复字符的滑动窗口。记录每个字符上一次出现的位置，右端加入新字符时，把左端移动到 `max(left, last[ch] + 1)`，此时以右端结尾的合法子串共有 `right - left + 1` 个，累加即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 128 个字符的位置表）

