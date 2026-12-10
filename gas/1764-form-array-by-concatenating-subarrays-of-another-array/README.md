# 1764. Form Array by Concatenating Subarrays of Another Array（GAS 版）

[LeetCode](https://leetcode.com/problems/form-array-by-concatenating-subarrays-of-another-array/)

## 思路

贪心按顺序为每个 group 在 nums 中找第一处完全匹配的连续片段，并把扫描位置推到片段末尾。

## GAS 要点

- 起点逐个右移尝试匹配；越界即判否。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * total)
- 空间：O(1)
