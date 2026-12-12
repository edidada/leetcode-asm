# 2895. Minimum Processing Time（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-processing-time/)

## 思路

每个处理器有 4 个核，任务数正好是处理器数的 4 倍。处理器可用时间越早，就让它吃最耗时的 4 个任务里的最长者：把 processorTime 升序、tasks 升序后，第 i 个处理器负责 tasks 末尾第 4i 块，该块的耗时上界是 `tasks[n-1-4i]`。

于是 `ans = max(processorTime[i] + tasks[n-1-4*i])`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log m + n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
