# 1814. Count Nice Pairs in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/count-nice-pairs-in-an-array/)

## 思路

key 等于 nums[i] 减其反转值，相同 key 的元素两两组成 nice pair。

## GAS 要点

- 排序后线性统计每段连续相同 key 的长度 k，贡献 C(k,2)；反转整数用除 10 循环。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
