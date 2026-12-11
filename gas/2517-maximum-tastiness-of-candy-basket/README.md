# 2517. Maximum Tastiness of Candy Basket（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-tastiness-of-candy-basket/)

## 思路

二分答案 `mid`，判断能否选出 `k` 个价格，使任意两两差值都不小于 `mid`。
排序后贪心检查：先选最小的价格，之后每当当前价格与上一个被选价格之差
不小于 `mid` 就选中它；能选够 `k` 个则 `mid` 可行。

答案具有单调性，因此可以二分。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log V)
- 空间：O(n)

