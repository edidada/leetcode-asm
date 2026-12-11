# 2335. Minimum Amount of Time to Fill Cups（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-amount-of-time-to-fill-cups/)

## 思路

每秒最多接两杯且必须是不同种类。设总杯数为 `sum`、最大单种杯数为 `max`，则答案为 `max(max, ceil(sum / 2))`：最大的一堆可能需要单独逐个处理，其余情况下每次两杯即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

