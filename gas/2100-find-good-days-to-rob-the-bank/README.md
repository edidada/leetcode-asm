# 2100. Find Good Days to Rob the Bank（GAS 版）

[LeetCode](https://leetcode.com/problems/find-good-days-to-rob-the-bank/)

## 思路

预处理每个位置向左连续非递增天数与向右连续非递减天数，两者都不小于 time 即为好日子。

## GAS 要点

- 两趟扫描分别填充前后缀连续性；判定时同时比较两个数组。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
