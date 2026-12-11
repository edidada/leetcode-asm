# 2760. Longest Even Odd Subarray With Threshold（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-even-odd-subarray-with-threshold/)

## 思路

枚举子数组起点 `l`，要求 `nums[l]` 是偶数且 `nums[l] <= threshold`。随后向右延伸，只要下一个元素不超过阈值且与前一元素奇偶性不同就继续；每个起点取长度最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

