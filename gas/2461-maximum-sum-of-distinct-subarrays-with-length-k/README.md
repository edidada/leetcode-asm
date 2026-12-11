# 2461. Maximum Sum of Distinct Subarrays With Length K（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-of-distinct-subarrays-with-length-k/)

## 思路

用滑动窗口维护长度不超过 `k` 的区间。数组 `counts` 记录窗口内每个值出现的次数，
变量 `distinct` 记录窗口内不同值的个数。窗口长度达到 `k` 且 `distinct == k` 时，
用当前窗口和更新答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)，V 为元素值域

