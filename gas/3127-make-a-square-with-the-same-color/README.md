# 3127. Make a Square with the Same Color（GAS 版）

[LeetCode](https://leetcode.com/problems/make-a-square-with-the-same-color/)

## 思路

最多只能修改一个格子，因此某个 2x2 方块能变成同色，当且仅当它当前的
黑色格子数为 0、1、3 或 4（即两种颜色的数量不是 2 比 2）。
枚举 3x3 中全部四个 2x2 方块判断即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

