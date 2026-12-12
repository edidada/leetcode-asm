# 3191. Minimum Operations to Make Binary Array Elements Equal to One I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-binary-array-elements-equal-to-one-i/)

## 思路

每次操作翻转连续 3 个元素。从左往右扫描，遇到 0 就必须翻转当前位置开始的窗口，否则这个 0 之后再也无法被覆盖。最后检查尾部是否仍为 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

