# 2270. Number of Ways to Split Array（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-split-array/)

## 思路

先遍历一次求整个数组的元素和 `total`。然后从左到右维护前缀和 `prefix`，后缀和就是 `total - prefix`。

对每个合法的切分点 `i`（`0 <= i < n - 1`），若 `prefix >= suffix`，方案数加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

