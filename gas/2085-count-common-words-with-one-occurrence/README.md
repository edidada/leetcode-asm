# 2085. Count Common Words With One Occurrence（GAS 版）

[LeetCode](https://leetcode.com/problems/count-common-words-with-one-occurrence/)

## 思路

对 words1 的每个单词分别统计它在两个数组中的出现次数，两者都为 1 时计数。

## GAS 要点

- 字符串相等判断封装成子例程；命中即可提前结束统计。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m*L)
- 空间：O(1)
