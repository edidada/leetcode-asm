# 3741. Minimum Distance Between Three Equal Elements II

[LeetCode](https://leetcode.com/problems/minimum-distance-between-three-equal-elements-ii/)

## 思路

三个下标 `i < j < k` 的距离 `|i-j| + |j-k| + |k-i|` 恒等于 `2 * (k - i)`，所以只需让两端尽量接近。对每个值维护最近出现的两个下标，遇到第三个时用 `k - i` 更新答案——最优解一定来自连续的三个同值下标。数组里存 `index + 1`，用 0 表示「还没出现」，调用结束再清零。

## 复杂度

- 时间：O(n)
- 空间：O(max(nums))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
