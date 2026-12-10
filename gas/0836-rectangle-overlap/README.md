# 836. Rectangle Overlap（GAS 版）

[LeetCode](https://leetcode.com/problems/rectangle-overlap/)

## 思路

两个矩形重叠当且仅当 x、y 两个方向的区间都相交。

## GAS 要点

- 矩形按 [x1,y1,x2,y2] 布局，用固定位移直接比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
