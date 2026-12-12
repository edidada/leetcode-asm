# 1648. Sell Diminishing-Valued Colored Balls（GAS 版）

[LeetCode](https://leetcode.com/problems/sell-diminishing-valued-colored-balls/)

## 思路

要卖得最多钱，一定是从当前最大值往下卖。设 `f(L) = sum(max(0, h - L))`，表示把所有颜色都卖到不超过 `L` 个时要卖的球数。`f` 单调不增，二分出最小的 `L` 使 `f(L) <= orders`。

之后：

1. 对每个 `h > L`，用等差数列 `(L+1 + h) * (h - L) / 2` 一次算完这段的钱；
2. 还剩 `orders - f(L)` 个球，每个值 `L`，直接乘。

全程对 `10^9+7` 取模，用 64 位整数避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log maxH)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
