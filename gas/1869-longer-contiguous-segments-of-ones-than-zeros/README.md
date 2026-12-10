# 1869. Longer Contiguous Segments of Ones than Zeros（GAS 版）

[LeetCode](https://leetcode.com/problems/longer-contiguous-segments-of-ones-than-zeros/)

## 思路

分别统计最长连续 1 段与最长连续 0 段，比较两者长度。

## GAS 要点

- 两个当前长度互相清零；结果用 setg 直接转 0/1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
