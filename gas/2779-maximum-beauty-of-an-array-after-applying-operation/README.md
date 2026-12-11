# 2779. Maximum Beauty of an Array After Applying Operation（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-beauty-of-an-array-after-applying-operation/)

## 思路

每个 `nums[i]` 经过操作后可以变成区间 `[nums[i]-k, nums[i]+k]` 内的任意整数。选出的元素能变成同一个值，当且仅当它们的最大值与最小值之差不超过 `2k`。排序后用滑动窗口维护满足该条件的最大区间长度。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

