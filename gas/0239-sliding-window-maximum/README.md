# 239. Sliding Window Maximum（GAS 版）

[LeetCode](https://leetcode.com/problems/sliding-window-maximum/)

## 思路

单调递减队列保存下标，队首即当前窗口最大值。

## GAS 要点

- 队首过期判断用 i - k 与队首下标比较；结果写入静态数组。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(k)
