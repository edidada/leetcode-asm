# 2437. Number of Valid Clock Times（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-valid-clock-times/)

## 思路

直接枚举 `00:00` 到 `23:59` 共 1440 个时刻，逐位与模式比较：`?` 匹配任意数字，`:` 必须匹配。统计完全匹配的时刻数。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(24 · 60) = O(1)
- 空间：O(1)

