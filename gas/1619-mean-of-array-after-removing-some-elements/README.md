# 1619. Mean of Array After Removing Some Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/mean-of-array-after-removing-some-elements/)

## 思路

排序后去掉最小的 `n/20` 个和最大的 `n/20` 个，对剩下的元素求和再除以个数，用双精度浮点返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
