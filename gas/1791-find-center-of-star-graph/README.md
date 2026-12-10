# 1791. Find Center of Star Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/find-center-of-star-graph/)

## 思路

星形图所有边共享中心，前两条边的公共端点就是中心。

## GAS 要点

- 只需比较四个端点值，命中即返回。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
