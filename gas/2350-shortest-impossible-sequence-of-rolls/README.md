# 2350. Shortest Impossible Sequence of Rolls（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-impossible-sequence-of-rolls/)

## 思路

长度为 `L` 的任意序列都能作为子序列出现，等价于能在 `rolls` 中从左到右找出 `L` 组互不重叠的、都包含 `1..k` 全部点数的区间。

因此一次扫描：用布尔数组记录当前组已经收集到的点数，凑齐 `k` 个就表示完成了一组，答案加一并清空记录。最终答案是完成组数加一——第一个无法凑齐的长度。

清空数组的总代价不会超过 O(n)：每完成一组至少消耗 `k` 个 roll。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

