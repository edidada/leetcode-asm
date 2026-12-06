# 1834. Single-Threaded CPU

[LeetCode](https://leetcode.com/problems/single-threaded-cpu/)

## 思路

先按入队时间（相同则按下标）对任务排序。用一个以 `(处理时间, 原下标)` 为键的最小堆模拟 CPU：当前时间下所有已到达的任务入堆，取出堆顶执行并累加处理时间；若堆为空，则把时间快进到下一个任务的入队时间。按执行顺序记录原下标。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
