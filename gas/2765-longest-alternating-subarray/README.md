# 2765. Longest Alternating Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-alternating-subarray/)

## 思路

交替子数组的相邻差必须依次为 `+1, -1, +1, ...`。枚举每个左端点，向后扩展并维护当前期望的差值，匹配后取反；长度大于 1 时更新答案。若不存在长度为 2 以上的交替子数组，返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

