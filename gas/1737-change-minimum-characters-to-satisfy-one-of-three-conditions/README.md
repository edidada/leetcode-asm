# 1737. Change Minimum Characters to Satisfy One of Three Conditions（GAS 版）

[LeetCode](https://leetcode.com/problems/change-minimum-characters-to-satisfy-one-of-three-conditions/)

## 思路

统计两串的字母频次，分别计算三种条件的代价并取最小值。

## GAS 要点

- 用前缀和枚举阈值 t，条件 1 与条件 2 可在同一趟循环里同时更新；阈值 -1 的情况单独用总长度初始化。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m + 26)
- 空间：O(1)
