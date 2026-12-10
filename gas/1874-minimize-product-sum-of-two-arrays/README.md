# 1874. Minimize Product Sum of Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-product-sum-of-two-arrays/)

## 思路

由排序不等式，把 nums1 升序、nums2 降序后求点积最小。

## GAS 要点

- 内部手写堆排序，避免自定义排序回调；点积直接按逆序下标相乘累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
