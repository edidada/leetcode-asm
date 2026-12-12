# 1574. Shortest Subarray to be Removed to Make Array Sorted（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-subarray-to-be-removed/description/)

## 思路

保留的必然是一段有序前缀 + 一段有序后缀：

1. 求最长有序前缀长度 `p`、最长有序后缀起点 `s`；
2. 初始答案 `min(n-p, s)`（只删后缀或只删前缀）；
3. 用双指针：对前缀每个位置 `i`，把后缀指针 `j` 推进到 `arr[j] >= arr[i]`，此时删除 `(i, j)` 区间，长度 `j-i-1`，取最小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
