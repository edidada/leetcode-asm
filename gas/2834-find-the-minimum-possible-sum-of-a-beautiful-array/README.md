# 2834. Find the Minimum Possible Sum of a Beautiful Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-minimum-possible-sum-of-a-beautiful-array/)

## 思路

不能同时出现和为 `target` 的两个数。取数依然从小到大：`1..target/2` 全部可用，之后必须跳过 `(target/2, target)` 这一段（它们会和前面配成 `target`），改取 `target, target+1, ...`。

设 `half = target/2`：`n <= half` 时答案是 `1+...+n`；否则是 `half(half+1)/2` 加上从 `target` 起的 `n-half` 个连续整数和，最后对 1e9+7 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
