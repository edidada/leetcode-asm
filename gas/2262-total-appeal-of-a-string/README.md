# 2262. Total Appeal of A String（GAS 版）

[LeetCode](https://leetcode.com/problems/total-appeal-of-a-string/)

## 思路

字符串的 appeal 等于所有子串中不同字符个数之和。反过来统计每个位置 `i` 上的
字符对答案的贡献：它第一次出现在某个子串中时，左端点可以在 `last[c]+1..i`
之间选择，右端点可以在 `i..n-1` 之间选择，因此贡献为
`(i - last[c]) * (n - i)`。其中 `last[c]` 是字符 `c` 上一次出现的位置。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(26)

