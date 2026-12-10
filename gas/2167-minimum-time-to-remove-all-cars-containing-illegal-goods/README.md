# 2167. Minimum Time to Remove All Cars Containing Illegal Goods（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-to-remove-all-cars-containing-illegal-goods/)

## 思路

如果只从左侧清除，代价等于最后一个 `1` 的下标加 1；如果只从右侧清除，代价等于 `n - 第一个 1 的下标`。更一般地，可以选择一个分割点：分割点左侧的 `1` 全部从左边清除，右侧的 `1` 全部从右边清除。枚举相邻两个 `1` 之间的分割点：

`cost = (前一个 1 的位置 + 1) + (n - 当前 1 的位置)`

再与两种单侧方案取最小值。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

