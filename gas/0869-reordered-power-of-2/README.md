# 869. Reordered Power of 2（GAS 版）

[LeetCode](https://leetcode.com/problems/reordered-power-of-2/)

## 思路

数字重排不改变“各十进制数字的出现次数”。把 n 的数字计数与 2^0 … 2^30 的数字计数逐一比较，一致即返回 true。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(31×log n)
- 空间：O(1)
