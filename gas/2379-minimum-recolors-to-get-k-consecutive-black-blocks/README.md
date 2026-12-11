# 2379. Minimum Recolors to Get K Consecutive Black Blocks（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-recolors-to-get-k-consecutive-black-blocks/)

## 思路

任何长度为 `k` 的连续区间要变成全黑，需要把其中的白色块 `W` 全部染色。用固定长度 `k` 的滑动窗口统计 `W` 的数量，维护最小值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

