# 2409. Count Days Spent Together（GAS 版）

[LeetCode](https://leetcode.com/problems/count-days-spent-together/)

## 思路

把每个 `"MM-DD"` 日期转换成一年中的第几天（按非闰年计算），得到 Alice 和 Bob 各自的时间区间。两人的共同时间为两个区间的交集，长度为 `max(0, min(leave) - max(arrive) + 1)`。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

