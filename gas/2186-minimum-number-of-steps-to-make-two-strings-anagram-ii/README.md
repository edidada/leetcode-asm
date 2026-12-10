# 2186. Minimum Number of Steps to Make Two Strings Anagram II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-steps-to-make-two-strings-anagram-ii/)

## 思路

分别统计两个字符串中每个字母的出现次数，得到每个字母的频次差。对于某个字母，如果 `s` 中比 `t` 中多 `d` 个，就必须从 `s` 删除 `d` 个；反之从 `t` 删除。所有字母的绝对差之和就是最少操作次数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + |t| + 26)
- 空间：O(1)

