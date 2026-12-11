# 2399. Check Distances Between Same Letters（GAS 版）

[LeetCode](https://leetcode.com/problems/check-distances-between-same-letters/)

## 思路

用长度 26 的数组记录每个字母第一次出现的下标（初始为 -1）。再次遇到同一个字母时，计算中间间隔 `second - first - 1`，与 `distance[letter]` 比较；全部匹配则返回 `true`。只出现一次的字母不参与检查。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 26 个下标）

