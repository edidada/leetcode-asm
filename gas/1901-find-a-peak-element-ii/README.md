# 1901. Find a Peak Element II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-a-peak-element-ii/)

## 思路

对列二分：取中间列的最大值所在行，比较左右邻居决定向哪一侧收缩。

## GAS 要点

- 越界的邻居视作 -1；返回值写入静态两元素数组。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log n)
- 空间：O(1)
