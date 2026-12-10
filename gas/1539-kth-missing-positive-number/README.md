# 1539. Kth Missing Positive Number（GAS 版）

[LeetCode](https://leetcode.com/problems/kth-missing-positive-number/)

## 思路

顺序扫描递增数组，累计每段空隙中缺失的正整数个数，定位第 k 个缺失值。

## GAS 要点

- 空隙大小为 arr[i]-prev-1；剩余 k 落入当前空隙时直接用 prev 加偏移。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
