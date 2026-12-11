# 2248. Intersection of Multiple Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/intersection-of-multiple-arrays/)

## 思路

由于每个数组内部元素互不相同，可以用计数数组统计 1..1000 中每个值出现在多少个数组里。出现次数等于 `numsSize` 的值就属于所有数组的交集，按 1..1000 的顺序扫描即可得到升序结果。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(元素总数 + 1000)
- 空间：O(1000)（静态计数与结果缓冲区）

