# 2261. K Divisible Elements Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/k-divisible-elements-subarrays/)

## 思路

枚举所有子数组。用前缀和快速得到子数组中能被 `p` 整除的元素个数，只保留个数
不超过 `k` 的子数组。把子数组的值序列做 64 位多项式哈希，放入开放寻址哈希表，
用哈希值加长度判重。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

