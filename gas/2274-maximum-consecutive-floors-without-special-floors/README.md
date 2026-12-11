# 2274. Maximum Consecutive Floors Without Special Floors（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-consecutive-floors-without-special-floors/)

## 思路

把特殊楼层排序。排序后，连续普通楼层只可能出现在：

- `bottom` 到第一个特殊楼层之间；
- 两个相邻特殊楼层之间；
- 最后一个特殊楼层到 `top` 之间。

分别计算这些区间的长度并取最大值。空数组时直接返回 `top - bottom + 1`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log m)，m 为特殊楼层数量
- 空间：O(m)

