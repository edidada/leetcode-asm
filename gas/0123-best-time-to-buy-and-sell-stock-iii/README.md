# 123. Best Time to Buy and Sell Stock III（GAS 版）

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/)

## 思路

四状态滚动 DP：buy1 / sell1 / buy2 / sell2。

## GAS 要点

- buy2 初值取 -100000000 充当负无穷。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
