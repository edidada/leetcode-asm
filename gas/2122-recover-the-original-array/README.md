# 2122. Recover the Original Array（GAS 版）

[LeetCode](https://leetcode.com/problems/recover-the-original-array/)

## 思路

排序后枚举 2k 为首元素与某元素的差（必须为正偶数），再用队列从小到大贪心配对 x 与 x+2k。

## GAS 要点

- 配对下界与新元素相等即配对成功、下界更大则说明该候选不可行；成功条件是队列清空且配对数等于 n/2。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
