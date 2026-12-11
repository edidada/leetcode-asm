# 2587. Rearrange Array to Maximize Prefix Score（GAS 版）

[LeetCode](https://leetcode.com/problems/rearrange-array-to-maximize-prefix-score/)

## 思路

排序后把最大的元素放在最前面，可以让前缀和尽可能大。于是从大到小累加前缀和，统计其中严格大于 0 的个数。

前缀和一旦不再为正，后续只会继续减小，可以直接停止。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

