# 2567. Minimum Score by Changing Two Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-score-by-changing-two-elements/)

## 思路

分数只由最大值与最小值之差决定。改动两个元素时，最优做法只会是：

- 把最大的两个元素压到最小值附近 → 差为 `a[n-1] - a[2]`；
- 把最小的两个元素抬到最大值附近 → 差为 `a[n-2] - a[1]`；
- 一大一小各改一个 → 差为 `a[n-3] - a[0]`。

取三者最小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
