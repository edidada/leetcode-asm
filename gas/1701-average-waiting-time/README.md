# 1701. Average Waiting Time（GAS 版）

[LeetCode](https://leetcode.com/problems/average-waiting-time/)

## 思路

维护厨师空闲时刻：每单开始于 `max(空闲时刻, 到达时刻)`，结束于开始时刻加制作时长，等待时间 = 结束 - 到达，累加后除以订单数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
