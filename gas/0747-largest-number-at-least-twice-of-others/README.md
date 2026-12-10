# 747. Largest Number At Least Twice of Others（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-number-at-least-twice-of-others/)

## 思路

维护最大值、次大值与最大值下标，最后验证最大值是否至少是次大的两倍。

## GAS 要点

- leal (%rdx,%rdx) 一次算两倍次大值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
