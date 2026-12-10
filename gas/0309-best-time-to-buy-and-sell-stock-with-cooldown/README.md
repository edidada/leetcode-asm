# 309. Best Time to Buy and Sell Stock with Cooldown（GAS 版）

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-cooldown/)

## 思路

三状态滚动 DP：hold / sold / rest，卖出后进入冷冻期。

## GAS 要点

- hold 初值取 0xC0000000 充当负无穷。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
