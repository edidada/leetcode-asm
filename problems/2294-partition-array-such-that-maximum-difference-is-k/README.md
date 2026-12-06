# 2294. Partition Array Such That Maximum Difference Is K

[LeetCode](https://leetcode.com/problems/partition-array-such-that-maximum-difference-is-k/)

## 思路

先把数组升序排序。为了让组数尽可能少，每一组应该尽量容纳更多元素。

从当前未分组的最小值 `x` 开始，把所有满足 `value - x <= k` 的元素都归入同一组；然后从下一个更大元素开始新的一组。排序后这些元素是连续的，因此一次扫描即可。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
