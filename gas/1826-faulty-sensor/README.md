# 1826. Faulty Sensor（GAS 版）

[LeetCode](https://leetcode.com/problems/faulty-sensor/)

## 思路

找到第一个不同位置后，检查两条错位一个元素的子序列判断哪条传感器丢了数据点。

## GAS 要点

- 循环到倒数第二个元素为止，避免越界访问 i+1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
