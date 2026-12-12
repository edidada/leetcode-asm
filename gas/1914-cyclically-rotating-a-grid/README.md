# 1914. Cyclically Rotating a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/cyclically-rotating-a-grid/)

## 思路

按层处理，每层的外圈是一个环，环上共有 `L` 个元素。顺时针旋转 `k` 次等价于把环按顺序整体后移 `k` 位：`dst[(i+k) % L] = src[i]`。

实现上先按「上边 → 右边 → 下边 → 左边」的顺序把整环摊平进一维缓冲，移位后按同样顺序写回。内层与实心层（1 行或 1 列）不会被遍历，因此没有重复写。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)（输出网格 + 环缓冲）

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
