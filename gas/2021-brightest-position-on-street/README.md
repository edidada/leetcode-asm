# 2021. Brightest Position on Street（GAS 版）

[LeetCode](https://leetcode.com/problems/brightest-position-on-street/)

## 思路

每盏灯拆成区间起点加一、终点后一位减一两个事件，按坐标排序后扫描求最大亮度。

## GAS 要点

- 事件打包成 (position<<32)|delta 的 64 位键；同坐标事件合并后再比较亮度，严格更大才更新答案。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
