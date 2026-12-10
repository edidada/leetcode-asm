# 1638. Count Substrings That Differ by One Character（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-that-differ-by-one-character/)

## 思路

枚举 s、t 的起始位置，同步向右扩展，统计恰好有一个字符不同的子串。

## GAS 要点

- 不同字符数超过 1 立即结束本次扩展；等于 1 时累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m*min(n,m))
- 空间：O(1)
