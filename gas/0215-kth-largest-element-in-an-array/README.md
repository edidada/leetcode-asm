# 215. Kth Largest Element in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/kth-largest-element-in-an-array/)

## 思路

复制到静态缓冲区后堆排序，取升序第 n-k 个。

## GAS 要点

- 下沉用 shll \ 求左孩子，比较两个孩子取较大者。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
