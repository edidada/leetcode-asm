# 1529. Minimum Suffix Flips（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-suffix-flips/)

## 思路

从左到右扫描，目标位与当前实际位不同就翻转一次后缀，统计翻转次数。

## GAS 要点

- 当前实际位用寄存器跟踪，翻转时同步更新；无需真正修改字符串。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
