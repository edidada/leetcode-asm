# 1726. Tuple with Same Product（GAS 版）

[LeetCode](https://leetcode.com/problems/tuple-with-same-product/)

## 思路

枚举所有下标对记录乘积，排序后统计相同乘积出现 k 次，每组贡献 4*k*(k-1)。

## GAS 要点

- 乘积用 64 位；排序用大顶堆原地完成，再线性扫描统计连续相同值的长度。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 log n)
- 空间：O(n^2)
