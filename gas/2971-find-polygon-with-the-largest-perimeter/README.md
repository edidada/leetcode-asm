# 2971. Find Polygon With the Largest Perimeter（GAS 版）

[LeetCode](https://leetcode.com/problems/find-polygon-with-the-largest-perimeter/)

## 思路

将数组升序排序，并求出所有元素之和。从最大的边开始向前尝试：如果除当前边外的其余边之和大于当前边，则这些边可以组成多边形，且周长最大；否则去掉当前边继续尝试。全部尝试失败返回 `-1`。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

