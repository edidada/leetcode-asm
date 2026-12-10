# 2033. Minimum Operations to Make a Uni-Value Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-a-uni-value-grid/)

## 思路

所有元素模 x 余数必须相同；把每个值除以 x 后取中位数，答案为到中位数的距离之和。

## GAS 要点

- 先以首元素余数为基准校验全表；排序后取中位下标 n/2。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n log(m*n))
- 空间：O(m*n)
