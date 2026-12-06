# 1814. Count Nice Pairs in an Array

[LeetCode](https://leetcode.com/problems/count-nice-pairs-in-an-array/)

## 思路

`nums[i] + rev(nums[j]) == nums[j] + rev(nums[i])` 等价于
`nums[i] - rev(nums[i]) == nums[j] - rev(nums[j])`。
因此为每个元素计算 `key = nums[i] - rev(nums[i])`，排序后相同 key 的元素组成一组，
组内长度为 `L` 时贡献 `L*(L-1)/2` 对，累加后对 `1e9+7` 取模。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
