# 1834. Single-Threaded CPU（GAS 版）

[LeetCode](https://leetcode.com/problems/single-threaded-cpu/)

## 思路

按入队时间排序任务，用（处理时间，原下标）的小根堆模拟 CPU，堆空时时间快进。

## GAS 要点

- 任务键为 (时间<<32)|下标；堆的 push/pop 手写，返回新堆大小或同时返回值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
