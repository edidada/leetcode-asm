# 2110. Number of Smooth Descent Periods of a Stock（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-smooth-descent-periods-of-a-stock/)

## 思路

一段长度 L 的连续平滑下降序列贡献 L*(L+1)/2 个周期，逐段累加。

## GAS 要点

- 平滑下降判定为 prices[i] == prices[i-1]-1；段结束时结算并重置长度。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
