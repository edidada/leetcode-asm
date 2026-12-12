# 3731. Find Missing Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/find-missing-elements/)

## 思路

元素值不超过 100，直接开 101 个标记位：扫一遍记下最小值和最大值并打标记，然后从最小值到最大值逐个检查，没被标记的就是缺失的数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 100)
- 空间：O(100)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
