# 1654. Minimum Jumps to Reach Home（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-jumps-to-reach-home/)

## 思路

BFS，状态是"当前位置 + 上一步是不是向后跳"，因为规则限制"不能连续两次向后跳"。

位置上界取 `max(x, 2000) + a + b`：超过这个范围的向右跳只会离目标更远（经典结论），因此队列与访问数组开到这个量级即可。遇到禁区就跳过，第一次弹出或首次到达 `x` 时的层数即答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(lim)
- 空间：O(lim)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
