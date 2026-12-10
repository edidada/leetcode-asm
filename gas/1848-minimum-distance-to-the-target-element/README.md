# 1848. Minimum Distance to the Target Element（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-distance-to-the-target-element/)

## 思路

扫描数组，对所有等于 target 的位置计算与 start 的距离并取最小。

## GAS 要点

- 绝对值用 neg 加 cmovs 两条指令完成。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
