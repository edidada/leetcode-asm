# 2400. Number of Ways to Reach a Position After Exactly k Steps（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-reach-a-position-after-exactly-k-steps/)

## 思路

在 `[startPos-k, startPos+k]` 范围内做滚动 DP。下标 `i` 表示位置 `startPos-k+i`，每走一步从左右相邻位置转移，累加时对 `1e9+7` 取模。最后读取 `endPos` 对应的格子。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k^2)
- 空间：O(k)

