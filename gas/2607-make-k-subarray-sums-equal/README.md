# 2607. Make K-Subarray Sums Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/make-k-subarray-sums-equal/)

## 思路

下标相差 `k` 的元素会互相影响，按 `gcd(n, k)` 分组后，每组内的元素最终必须相等。对每组排序并取中位数，组内所有元素到中位数的绝对差之和即该组的最小代价，累加所有组。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

