# 2962. Count Subarrays Where Max Element Appears at Least K Times（GAS 版）

[LeetCode](https://leetcode.com/problems/count-subarrays-where-max-element-appears-at-least-k-times/)

## 思路

先求整个数组的最大值 mx。用双指针：右端 i 前进时维护窗口内 mx 的出现次数 cnt；只要 `cnt >= k`，就把左端 j 右移（移掉的若是 mx 就减计数），每移一次就说明「以 j-1 为左端点、i 为右端点及其右边任意结尾」都合法，累加 `n - i`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
