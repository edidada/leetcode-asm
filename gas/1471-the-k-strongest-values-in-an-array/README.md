# 1471. The k Strongest Values in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/the-k-strongest-values-in-an-array/)

## 思路

先升序排序，中位数取 `arr[(n-1)/2]`。

用双指针 `lo/hi` 从两端比较 `|arr[lo] - med|` 与 `|arr[hi] - med|`：左边更大就取左边，否则取右边（差值相等时右边数值更大，符合"平局取大"的规则）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(k)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
