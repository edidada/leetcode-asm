# 2279. Maximum Bags With Full Capacity of Rocks（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-bags-with-full-capacity-of-rocks/)

## 思路

第 `i` 个袋子还缺 `capacity[i] - rocks[i]` 块石头才能装满。

把所有缺口从小到大排序，然后依次用 `additionalRocks` 去补。因为缺口越小越容易补满，贪心地优先补小缺口可以得到最多的满袋数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

