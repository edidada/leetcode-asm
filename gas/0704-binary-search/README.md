# 704. Binary Search（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-search/)

## 思路

维护闭区间 `[lo, hi)`，每轮取 `mid = lo + (hi - lo) / 2`，按 `nums[mid]` 与 `target` 的大小关系收缩左界或右界，找到返回 `mid`，否则返回 `-1`。

## GAS 要点

- `shrl $1, %edx` 对非负的 `hi - lo` 做无符号右移实现除 2。
- `cmpl %edx, %r8d` 计算 `nums[mid] - target`，`je` / `jl` 完成三路分支。
- `leal 1(%rdx), %eax` 一条指令完成 `lo = mid + 1`。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
