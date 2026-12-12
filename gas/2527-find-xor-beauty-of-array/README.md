# 2527. Find Xor-Beauty of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-xor-beauty-of-array/)

## 思路

三元组表达式 `((i|j) & k)` 的异或和可以化简为所有元素的异或：对于任意一对不同下标，它们在 `i`、`j` 两个位置各出现一次而互相抵消，只有 `i == j == k` 的项保留下来。

所以直接把数组全部异或起来即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
