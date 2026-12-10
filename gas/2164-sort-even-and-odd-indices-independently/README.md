# 2164. Sort Even and Odd Indices Independently（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-even-and-odd-indices-independently/)

## 思路

把数组复制到静态缓冲区，然后用选择排序分别处理两组下标：偶数下标的元素按升序排列，奇数下标的元素按降序排列。排序只在同组内交换，元素始终留在原下标位置。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（静态结果缓冲区）

