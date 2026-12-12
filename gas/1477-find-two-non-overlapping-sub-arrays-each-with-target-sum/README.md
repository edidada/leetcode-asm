# 1477. Find Two Non-overlapping Sub-arrays Each With Target Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/find-two-non-overlapping-sub-arrays-each-with-target-sum/)

## 思路

数组元素全为正数，用滑动窗口 `[l, r]` 维护和不超过 `target` 的区间：

- `sum > target` 时右移 `l`；
- `sum == target` 时得到一个候选子数组，长度 `len = r - l + 1`。

同时维护 `best[i]`：位置 `i` 及之前出现过的、和等于 `target` 的最短长度。当窗口为 `[l, r]` 时，与之不重叠的最优伙伴就是 `best[l-1]`，两者长度之和用于更新答案。最后 `best[r] = min(best[r-1], len)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
