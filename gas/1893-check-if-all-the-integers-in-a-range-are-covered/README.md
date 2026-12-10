# 1893. Check if All the Integers in a Range Are Covered（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-all-the-integers-in-a-range-are-covered/)

## 思路

用布尔数组标记 1..50 中被区间覆盖的数，再检查目标区间是否全部被标记。

## GAS 要点

- 区间端点都不超过 50，标记表只需 51 字节。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 50)
- 空间：O(1)
