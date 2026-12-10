# 1700. Number of Students Unable to Eat Lunch（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-students-unable-to-eat-lunch/)

## 思路

用计数模拟环形队列：先统计偏好 0 与 1 的人数，再按三明治顺序消耗。

## GAS 要点

- 队首三明治无人接受时立即结束，剩下的人数就是答案。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
