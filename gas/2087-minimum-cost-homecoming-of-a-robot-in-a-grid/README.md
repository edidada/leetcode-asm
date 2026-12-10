# 2087. Minimum Cost Homecoming of a Robot in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-homecoming-of-a-robot-in-a-grid/)

## 思路

所有单调路径经过的行列相同：向右下走覆盖 (start, home]、向左上走覆盖 [home, start)，行列分别累加。

## GAS 要点

- 行列两段逻辑完全对称；第 7、8 个参数从 8(%rsp)、16(%rsp) 读取。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)
