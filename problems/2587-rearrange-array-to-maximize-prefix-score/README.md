# 2587. Rearrange Array to Maximize Prefix Score

[LeetCode](https://leetcode.com/problems/rearrange-array-to-maximize-prefix-score/)

## 思路

排序后把最大的元素放在最前面，可以让前缀和尽可能大。于是从大到小累加前缀和，统计其中严格大于 0 的个数。

前缀和一旦不再为正，后续只会继续减小，可以直接停止。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
