# 2124. Check if All A's Appears Before All B's（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-all-as-appears-before-all-bs/)

## 思路

从左到右扫描，记录是否已经遇到过 `b`。若在遇到 `b` 之后又看到 `a`，说明存在 `ba` 子串，返回 false；否则返回 true。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

