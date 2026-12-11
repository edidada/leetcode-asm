# 2848. Points That Intersect With Cars（GAS 版）

[LeetCode](https://leetcode.com/problems/points-that-intersect-with-cars/)

## 思路

把所有区间 `[start, end]` 内的整数点标到一个大小为 101 的布尔数组中，最后统计 `1..100` 内被标记的点的数量。区间端点和坐标范围都很小，直接覆盖即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(区间总长度 + 100)
- 空间：O(100)

