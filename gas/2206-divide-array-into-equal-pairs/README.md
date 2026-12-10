# 2206. Divide Array Into Equal Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/divide-array-into-equal-pairs/)

## 思路

数组能分成若干相等数对，当且仅当每个数值出现的次数都是偶数。使用计数数组的奇偶翻转，最后检查是否全部为 0。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + U)，U 为值域大小
- 空间：O(U)

