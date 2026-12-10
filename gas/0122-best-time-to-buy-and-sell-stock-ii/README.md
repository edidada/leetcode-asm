# 122. Best Time to Buy and Sell Stock II（GAS 版）

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-ii/)

## 思路

贪心累加所有相邻上涨的差值。

## GAS 要点

- 本目录的 test.c 自行声明原型，导出符号仍是 maxProfit，与单题链接互不冲突。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
