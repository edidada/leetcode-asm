# 1864. Minimum Number of Swaps to Make the Binary String Alternating（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-swaps-to-make-the-binary-string-alternating/)

## 思路

统计 0 与 1 的个数判断可行性，再算两种交替模式的错位数，交换次数是错位数的一半。

## GAS 要点

- 错位数与补集相关；数量不等时只能采用较多字符开头的模式。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
