# 2438. Range Product Queries of Powers（GAS 版）

[LeetCode](https://leetcode.com/problems/range-product-queries-of-powers/)

## 思路

先把 `n` 的二进制中所有为 1 的位拆成对应的 2 的幂，得到有序的幂数组。对每个查询区间 `[l, r]` 顺序累乘这些幂，并在每一步对 `1e9+7` 取模。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n + q · log n)
- 空间：O(q)

