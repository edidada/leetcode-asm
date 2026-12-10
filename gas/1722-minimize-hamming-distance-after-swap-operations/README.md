# 1722. Minimize Hamming Distance After Swap Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-hamming-distance-after-swap-operations/)

## 思路

可交换的下标构成连通分量，同一分量内 source 的值可任意重排，逐分量统计能配对的数量。

## GAS 要点

- 并查集用路径减半，分量用静态链表串起来；用 root+1 作时间戳区分不同分量的计数表。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + e)
- 空间：O(n)
