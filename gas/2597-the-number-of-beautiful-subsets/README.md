# 2597. The Number of Beautiful Subsets（GAS 版）

[LeetCode](https://leetcode.com/problems/the-number-of-beautiful-subsets/)

## 思路

回溯枚举所有子集。用计数数组保存当前子集中每个数字出现次数，在决定加入 `x`
之前，检查 `x-k` 和 `x+k` 是否已经出现。若都没有出现，则可以加入并继续递归。
最后减去空集。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2ⁿ)
- 空间：O(max(nums))

