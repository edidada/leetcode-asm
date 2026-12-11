# 2529. Maximum Count of Positive Integer and Negative Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-count-of-positive-integer-and-negative-integer/)

## 思路

一次遍历数组，分别统计大于 0 和小于 0 的元素个数，最后返回两者的较大值。0 不计入任何一方。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

