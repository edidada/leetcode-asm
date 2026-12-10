# 1566. Detect Pattern of Length M Repeated K or More Times（GAS 版）

[LeetCode](https://leetcode.com/problems/detect-pattern-of-length-m-repeated-k-or-more-times/)

## 思路

枚举起点，把 arr[i+j] 与 arr[i+j-m] 逐个比较，连续匹配 (k-1)*m 个即成功。

## GAS 要点

- 起点上限是 n-m*k；内层用增量比较避免重复遍历。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)
