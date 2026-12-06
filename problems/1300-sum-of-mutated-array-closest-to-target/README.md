# 1300. Sum of Mutated Array Closest to Target

[LeetCode](https://leetcode.com/problems/sum-of-mutated-array-closest-to-target/)

## 思路

对于候选值 `value`，把数组中所有大于它的元素改成它，得到的和记为 `sum(value)`。
`sum(value)` 随 `value` 单调不减，因此在 `[0, max(arr)]` 上二分，
找到最小的使 `sum(value) >= target` 的值。

最优解只可能是这个值或它减一，分别计算与 `target` 的绝对差，取差值更小者；
差值相同时取较小的值。

## 复杂度

- 时间：O(n log max(arr))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
