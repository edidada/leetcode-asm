# 2397. Maximum Rows Covered by Columns（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-rows-covered-by-columns/)

## 思路

先把每一行压缩成一个列位掩码。枚举所有包含 `numSelect` 列的列集合，逐行检查该行的掩码是否被列集合完全包含，统计覆盖行数并取最大值。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n · m · n)
- 空间：O(m)

