# 1921. Eliminate Maximum Number of Monsters（GAS 版）

[LeetCode](https://leetcode.com/problems/eliminate-maximum-number-of-monsters/)

## 思路

每只怪到达时间为 ceil(dist/speed)，排序后第 i 只必须在不晚于第 i 分钟被消灭。

## GAS 要点

- 到达时间原地写回 dist 数组；排序用堆排序，随后线性检查。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
