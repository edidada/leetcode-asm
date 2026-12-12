# 3042. Count Prefix and Suffix Pairs I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-prefix-and-suffix-pairs-i/)

## 思路

暴力枚举所有下标对 `(i, j)` 且 `i < j`，判断 `words[i]` 是否同时是 `words[j]` 的前缀和后缀：先比较长度，再逐字符比较前缀与末尾对应位置。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² × L)
- 空间：O(1)

