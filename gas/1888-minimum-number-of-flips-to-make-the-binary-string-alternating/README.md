# 1888. Minimum Number of Flips to Make the Binary String Alternating（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-make-the-binary-string-alternating/)

## 思路

允许旋转等价于枚举长度为 n 的循环窗口，滑动维护一种交替模式的错位数，另一种模式为 n 减错位数。

## GAS 要点

- 把字符串复制两份以便环形访问；每个窗口取两种模式的较小值，再对所有旋转取最小。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
