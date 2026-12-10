# 1437. Check If All 1s Are at Least Length K Places Away（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-all-1s-are-at-least-length-k-places-away/)

## 思路

记录上一个 1 的下标，若相邻两个 1 之间的 0 的个数小于 k 则返回 false。

## GAS 要点

- 用 -1 作为尚未遇到 1 的哨兵；两下标之差减一就是中间的 0 的个数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
