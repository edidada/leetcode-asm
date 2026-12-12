# 3032. Count Numbers With Unique Digits II（GAS 版）

[LeetCode](https://leetcode.com/problems/count-numbers-with-unique-digits-ii/)

## 思路

区间上界不超过 1000，直接枚举 `[a, b]` 中每个数。用 10 位二进制掩码记录出现过的数字，逐位取模检查是否重复。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 位掩码用 btl / btsl 逐位判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((b - a + 1) log b)
- 空间：O(1)

