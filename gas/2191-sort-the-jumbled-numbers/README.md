# 2191. Sort the Jumbled Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-the-jumbled-numbers/)

## 思路

先用 `mapping` 把每个数字逐位转换成映射值，映射值可能超过 32 位，因此用 64 位保存。然后对下标数组做稳定归并排序：比较时使用映射值，映射值相同时保留下标原有的先后顺序。最后按下标顺序输出原数组。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 位数 + n log n)
- 空间：O(n)

