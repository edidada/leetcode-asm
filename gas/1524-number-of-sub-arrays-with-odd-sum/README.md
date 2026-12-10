# 1524. Number of Sub-arrays With Odd Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-sub-arrays-with-odd-sum/)

## 思路

维护前缀和的奇偶性：奇数前缀与之前偶数前缀配对、偶数前缀与之前奇数前缀配对。

## GAS 要点

- 偶数前缀计数初值为 1 表示空前缀；结果用 64 位累加后取模。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
