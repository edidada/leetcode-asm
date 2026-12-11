# 2576. Find the Maximum Number of Marked Indices（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-number-of-marked-indices/)

## 思路

先排序。把数组分成左右两半，用双指针配对：

- `i` 从 0 开始（前半部分），`j` 从 `n/2` 开始（后半部分）；
- 若 `2 * nums[i] <= nums[j]`，说明可以同时标记这两个下标，答案加 2，两个指针都后移；
- 否则 `j` 后移，寻找更大的另一半。

这样能把较大的数与较小的数一一匹配，得到最大标记数量。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

