# 899. Orderly Queue（GAS 版）

[LeetCode](https://leetcode.com/problems/orderly-queue/)

## 思路

`k >= 2` 时可以把任意字符挪到任意位置，等价于对字符串整体排序；`k == 1` 时只能做循环位移，枚举所有轮转取字典序最小者。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：k=1 为 O(n²)，k≥2 为 O(n log n)
- 空间：O(n)
