# 3024. Type of Triangle（GAS 版）

[LeetCode](https://leetcode.com/problems/type-of-triangle/)

## 思路

把三条边升序排序。若最短两边之和小于等于最长边，则不能构成三角形，返回 `"none"`；否则根据三边相等情况返回 `"equilateral"`、`"isosceles"` 或 `"scalene"`。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

