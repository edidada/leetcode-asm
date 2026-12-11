# 2453. Destroy Sequential Targets（GAS 版）

[LeetCode](https://leetcode.com/problems/destroy-sequential-targets/)

## 思路

按 `nums[i] % space` 分组，同一余数中的目标可以被同一条链全部摧毁。取元素最多的组，答案为该组中最小的元素。由于余数范围可能很大，使用开放寻址哈希表统计每组的大小和最小值。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

