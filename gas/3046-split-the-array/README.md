# 3046. Split the Array（GAS 版）

[LeetCode](https://leetcode.com/problems/split-the-array/)

## 思路

拆分后两个子数组内部都不能有重复元素，因此原数组中同一个值最多出现两次：一次分到左边，一次分到右边。统计每个值的出现次数，若存在次数大于 2 的值，返回 `false`，否则返回 `true`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 100)
- 空间：O(100)

