# 2680. Maximum OR（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-or/)

## 思路

只有被左移的元素会「失去」它原有的位，其余元素保持不变，因此枚举左移哪一个元素即可。

预处理前缀或 `pre[i]` 与后缀或 `suf[i]`，对每个 `i` 求 `pre[i] | (nums[i] << k) | suf[i+1]` 的最大值（64 位）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
