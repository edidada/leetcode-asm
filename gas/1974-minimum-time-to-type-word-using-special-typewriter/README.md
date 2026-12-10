# 1974. Minimum Time to Type Word Using Special Typewriter（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-to-type-word-using-special-typewriter/)

## 思路

每输入一个字母花 1 秒，另加指针沿环形移动的最短距离。

## GAS 要点

- 差值绝对值超过 13 时改走反方向，距离为 26 减原距离。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
