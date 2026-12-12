# 2730. Find the Longest Semi-Repetitive Substring（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-longest-semi-repetitive-substring/)

## 思路

双指针滑动窗口，窗口内维护「相邻相等字符对的个数」。右端扩张时若与前一个字符相同则计数 +1；计数超过 1 就不断右移左端，直到恢复合法。窗口长度最大值即答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
