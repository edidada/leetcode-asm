# 1881. Maximum Value after Insertion（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-after-insertion/)

## 思路

正数插入到第一个比 x 小的数字之前，负数插入到第一个比 x 大的数字之前。

## GAS 要点

- 插入位置确定后单趟搬运并写入；负数要跳过前导负号。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
