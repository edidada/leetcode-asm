# 167. Two Sum II - Input Array Is Sorted（GAS 版）

[LeetCode](https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/)

## 思路

有序数组双指针：和偏小左移、偏大右移，返回 1-based 下标。

## GAS 要点

- 结果写入静态 ts2_result，未找到时把 returnSize 置 0。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
