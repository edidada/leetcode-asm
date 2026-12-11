# 2442. Count Number of Distinct Integers After Reverse Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-distinct-integers-after-reverse-operations/)

## 思路

用一个布尔集合记录原数组中的每个数，以及每个数反转十进制位后得到的数。最后统计集合中不同值的个数。由于数值不超过 10^6，集合大小固定为 1000001。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n × d + 10^6)，d 为位数
- 空间：O(10^6)（静态布尔集合）

