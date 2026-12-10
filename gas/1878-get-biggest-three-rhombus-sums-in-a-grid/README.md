# 1878. Get Biggest Three Rhombus Sums in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/get-biggest-three-rhombus-sums-in-a-grid/)

## 思路

枚举中心与半径，沿四条边累加后减去重复计算的四个顶点，插入大小为 3 的降序去重表。

## GAS 要点

- 四个顶点在两条边上各算一次，因此各减一次；单点菱形（半径 0）单独处理。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n*min(m,n)^2)
- 空间：O(1)
