# 2358. Maximum Number of Groups Entering a Competition（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-groups-entering-a-competition/)

## 思路

把学生按成绩排序后，按人数 `1, 2, 3, ...` 依次分组：人数严格递增，后一组每人成绩都不低于前一组，因此总分也严格递增。

问题于是变成：最大的 `k` 使 `1 + 2 + ... + k <= n`，即三角数不超过 `n`。循环累加即可，数组内容无需使用。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(√n)
- 空间：O(1)

