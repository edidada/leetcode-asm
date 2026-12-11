# 2651. Calculate Delayed Arrival Time（GAS 版）

[LeetCode](https://leetcode.com/problems/calculate-delayed-arrival-time/)

## 思路

推迟后的时间是 `arrivalTime + delayedTime`，24 小时制下对 24 取模即可。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

