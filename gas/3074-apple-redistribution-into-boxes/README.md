# 3074. Apple Redistribution into Boxes（GAS 版）

[LeetCode](https://leetcode.com/problems/apple-redistribution-into-boxes/)

## 思路

先统计所有苹果的总数。把箱子容量升序排序，然后从最大的箱子开始累加容量，直到总容量不小于苹果总数，此时使用的箱子数量最少。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log m)
- 空间：O(1)

