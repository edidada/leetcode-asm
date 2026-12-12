# 3028. Ant on the Boundary（GAS 版）

[LeetCode](https://leetcode.com/problems/ant-on-the-boundary/)

## 思路

从位置 0 出发，依次累加移动距离。若某次移动后位置重新变为 0，说明蚂蚁回到了边界，计数加一。遍历结束返回计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

