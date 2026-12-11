# 2750. Ways to Split Array Into Good Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/ways-to-split-array-into-good-subarrays/)

## 思路

好子数组必须恰好含有一个 1。设相邻两个 1 之间有 `z` 个 0，那么切分点可以放在这 `z + 1` 个空隙中的任意一个。把所有相邻 1 的选择数相乘，并对 `1e9+7` 取模。若数组中没有 1，答案为 0。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

