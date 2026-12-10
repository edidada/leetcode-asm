# 1599. Maximum Profit of Operating a Centennial Wheel（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-profit-of-operating-a-centennial-wheel/)

## 思路

按轮次模拟：每轮先到达一批游客，最多让 4 人上轮，累加利润并记录最大值出现的轮数。

## GAS 要点

- 没有新游客且等待队列为空时结束；利润必须严格变大才更新轮数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 游客数/4)
- 空间：O(1)
