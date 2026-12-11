# 2520. Count the Digits That Divide a Number（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-digits-that-divide-a-number/)

## 思路

逐位分解 `num`，对每一位非零数字判断 `num % digit == 0`，满足则计数加一。数字 0 直接跳过，避免除零。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

