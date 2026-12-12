# 3341. Find Minimum Time to Reach Last Room I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-minimum-time-to-reach-last-room-i/)

## 思路

把房间看成结点，相邻房间连边。从 `(0,0)` 出发做 Dijkstra：到达相邻房间的耗时固定为 1 秒，但进入时间不能早于该房间的 `moveTime`，所以新时间为 `max(当前时间, moveTime[邻居]) + 1`。由于 `n, m <= 50`，用 O(V²) 的朴素 Dijkstra 即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((nm)²)
- 空间：O(nm)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
