# 1588. Sum of All Odd Length Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-all-odd-length-subarrays/)

## 思路

枚举所有奇数长度窗口并累加窗口和，时间复杂度 O(n^2)。

## GAS 要点

- 长度从 1 开始每次加 2，起点上限为 n-len。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
