# 2200. Find All K-Distant Indices in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-all-k-distant-indices-in-an-array/)

## 思路

先扫描一遍，把所有等于 `key` 的下标收集到静态数组里。然后再扫描一遍每个
下标 `i`，用一个只前进不后退的指针 `j` 指向第一个 `>= i - k` 的 key 位置；
若该位置 `<= i + k`，就说明存在合法的 `j`，把 `i` 输出。两遍都是线性时间。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（key 位置与答案的静态缓冲区）

