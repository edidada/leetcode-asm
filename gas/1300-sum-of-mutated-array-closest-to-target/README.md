# 1300. Sum of Mutated Array Closest to Target（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-mutated-array-closest-to-target/)

## 思路

对候选值二分：sum(min(arr[i], value)) 单调不减，找到最小的使和达到 target 的值，再与前一个值比较绝对差。

## GAS 要点

- 内部 helper 用 .L 前缀局部符号；5 次 push 加 16 字节栈槽保持调用对齐。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
