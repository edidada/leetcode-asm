# 3208. Alternating Groups II（GAS 版）

[LeetCode](https://leetcode.com/problems/alternating-groups-ii/)

## 思路

环形数组的窗口可以复制成 2n 的线性数组处理。维护长度为 k 的窗口内相邻相等对数（坏对数），滑动时删掉左边一对、加入右边一对。坏对数为 0 时该起点构成交替组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

