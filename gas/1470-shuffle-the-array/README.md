# 1470. Shuffle the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/shuffle-the-array/)

## 思路

把数组前半段与后半段交错排列：结果偶数位取前段、奇数位取后段。

## GAS 要点

- 输出下标用 2i 与 2i+1 直接计算，无需额外指针。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
