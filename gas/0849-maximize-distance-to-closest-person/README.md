# 849. Maximize Distance to Closest Person（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-distance-to-closest-person/)

## 思路

记录每个已坐人的位置。最左侧空隙答案就是第一个 1 的下标，最右侧是 `n-1-最后一个1`，中间长度为 len 的空隙答案是 `(len+1)/2`。取最大值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
