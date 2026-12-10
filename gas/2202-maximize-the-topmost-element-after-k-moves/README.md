# 2202. Maximize the Topmost Element After K Moves（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-the-topmost-element-after-k-moves/)

## 思路

分两种情况：

1. 用掉 `k-1` 步移除前 `k-1` 个元素，最后一步把其中最大的放回顶部，
   答案为 `max(nums[0..k-2])`。
2. 直接移除 `k` 个元素，让 `nums[k]` 成为顶部（要求 `k < n`）。

两者取最大即可。`k = 0` 时直接返回 `nums[0]`。只有一个元素时，每步都必须
移除它，因此 `k` 为奇数时数组必然为空，返回 -1；否则可以移除后再放回。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

