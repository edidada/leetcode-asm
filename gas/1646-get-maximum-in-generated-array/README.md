# 1646. Get Maximum in Generated Array（GAS 版）

[LeetCode](https://leetcode.com/problems/get-maximum-in-generated-array/)

## 思路

按规则生成：偶数下标取 nums[i/2]，奇数下标取 nums[i/2]+nums[i/2+1]，同时维护最大值。

## GAS 要点

- shr 求半下标，奇数分支用 4(%r8,%rdx,4) 取相邻项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
