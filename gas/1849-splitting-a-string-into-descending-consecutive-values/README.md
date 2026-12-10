# 1849. Splitting a String Into Descending Consecutive Values（GAS 版）

[LeetCode](https://leetcode.com/problems/splitting-a-string-into-descending-consecutive-values/)

## 思路

回溯枚举第一段的结束位置，之后每段必须恰好等于前一段减一，至少拆成两段。

## GAS 要点

- 用 64 位无符号整数解析，超过 0x1999999999999998 就剪枝；每段过长即停止。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
