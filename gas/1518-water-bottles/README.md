# 1518. Water Bottles（GAS 版）

[LeetCode](https://leetcode.com/problems/water-bottles/)

## 思路

模拟兑换过程：每 numExchange 个空瓶换一瓶新水，累加喝到的瓶数。

## GAS 要点

- 每轮用 divl 同时得到新瓶数与剩余空瓶，剩余加新瓶继续下一轮。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
