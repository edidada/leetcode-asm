# 2260. Minimum Consecutive Cards to Pick Up（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-consecutive-cards-to-pick-up/)

## 思路

用数组记录每张牌上一次出现的下标。遍历到某张牌时，如果它之前出现过，就用 `i - last + 1` 更新最短区间长度，然后刷新它的最近位置。题目保证牌面值不超过 1000000，因此可以直接用值当下标。

为了避免每次调用都清空 100 万个位置，使用一个自增的「调用代号」：只有代号与当前调用一致时，记录的位置才有效。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)，其中 V = 1000001

