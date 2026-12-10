# 1535. Find the Winner of an Array Game（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-winner-of-an-array-game/)

## 思路

维护擂主与连胜次数，依次挑战；连胜达到 k 即返回，遍历完则擂主就是最大值。

## GAS 要点

- 擂主被替换时连胜重置为 1，否则连胜加一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
