# 3143. Maximum Points Inside the Square（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-points-inside-the-square/)

## 思路

以原点为中心、边平行于坐标轴的方形能包含一个点，当且仅当半边长不小于
`d = max(|x|, |y|)`。把所有点按 d 排序后分组：距离相同的点要么全部包含，
要么全部不包含。用 26 位掩码记录已经包含的标签，若某一组内部出现重复标签，
或与更小距离的标签冲突，则这一组不能包含，之前的点数就是答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

