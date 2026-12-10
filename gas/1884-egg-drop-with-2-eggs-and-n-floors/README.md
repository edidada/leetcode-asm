# 1884. Egg Drop With 2 Eggs and N Floors（GAS 版）

[LeetCode](https://leetcode.com/problems/egg-drop-with-2-eggs-and-n-floors/)

## 思路

k 次操作最多覆盖 k(k+1)/2 层，找最小的 k 使该值不小于 n。

## GAS 要点

- 递增 k 并即时计算三角形数，找到即返回。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)
