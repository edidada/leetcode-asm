# 2079. Watering Plants（GAS 版）

[LeetCode](https://leetcode.com/problems/watering-plants/)

## 思路

模拟浇水，水量不足时回河边装满再走回当前植物，额外代价为两倍下标。

## GAS 要点

- 每浇一株固定走一步；往返代价在浇水前累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
