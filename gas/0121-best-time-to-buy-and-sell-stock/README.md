# 121. Best Time to Buy and Sell Stock（GAS 版）

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock/)

## 思路

维护历史最低价与当前最大利润。

## GAS 要点

- cmovg/cmovl 一次完成取最大利润与更新最低价。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
