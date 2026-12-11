# 2616. Minimize the Maximum Difference of Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-the-maximum-difference-of-pairs/)

## 思路

排序后二分最大差值 `d`。检查时贪心扫描：若 `nums[i+1] - nums[i] <= d` 就选这一对并跳过两个元素，否则只跳过 `nums[i]`。能选出至少 `p` 对则 `d` 可行。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log V)
- 空间：O(n)

