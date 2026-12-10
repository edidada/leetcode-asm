# 1779. Find Nearest Point That Has the Same X or Y Coordinate（GAS 版）

[LeetCode](https://leetcode.com/problems/find-nearest-point-that-has-the-same-x-or-y-coordinate/)

## 思路

只考虑与目标点同 x 或同 y 的点，取曼哈顿距离最小者，距离相同取下标更小者。

## GAS 要点

- 绝对值用 neg 加 cmovs 的两条指令技巧；严格小于才更新，天然保证取最小下标。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
