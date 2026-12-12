# 2211. Count Collisions on a Road（GAS 版）

[LeetCode](https://leetcode.com/problems/count-collisions-on-a-road/)

## 思路

向左开的车只要左侧出现过 `R`（或停下的事故车）就会撞上；向右开的车只要右侧出现过 `L` 也一样。

因此只有「第一个 `R`」到「最后一个 `L`」这段区间内的车会参与碰撞，区间内的 `S` 是静止车不贡献次数，其余车辆各贡献 1 次碰撞。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
