# 3111. Minimum Rectangles to Cover Points（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-rectangles-to-cover-points/)

## 思路

所有点的 y 坐标不影响答案，只有 x 重要。把 x 升序排序后贪心：从最小的未覆盖 x 开始放一个宽 w 的矩形，右边界为 x+w，连续跳过所有不超过该边界的点，矩形数加一。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

