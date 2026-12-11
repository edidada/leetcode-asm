# 2294. Partition Array Such That Maximum Difference Is K（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-such-that-maximum-difference-is-k/)

## 思路

先把数组升序排序。为了让组数尽可能少，每一组应该尽量容纳更多元素。

从当前未分组的最小值 `x` 开始，把所有满足 `value - x <= k` 的元素都归入同一组；然后从下一个更大元素开始新的一组。排序后这些元素是连续的，因此一次扫描即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

