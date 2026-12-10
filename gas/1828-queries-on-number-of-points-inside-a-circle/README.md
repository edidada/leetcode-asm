# 1828. Queries on Number of Points Inside a Circle（GAS 版）

[LeetCode](https://leetcode.com/problems/queries-on-number-of-points-inside-a-circle/)

## 思路

对每个查询枚举所有点，比较平方距离与半径平方，避免开方。

## GAS 要点

- 第 7 个参数在 8(%rsp) 读取；结果写入静态数组并返回。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q * n)
- 空间：O(q)
