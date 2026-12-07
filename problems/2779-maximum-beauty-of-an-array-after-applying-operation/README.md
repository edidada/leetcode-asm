# 2779. Maximum Beauty of an Array After Applying Operation

[LeetCode](https://leetcode.com/problems/maximum-beauty-of-an-array-after-applying-operation/)

## 思路

每个 `nums[i]` 经过操作后可以变成区间 `[nums[i]-k, nums[i]+k]` 内的任意整数。选出的元素能变成同一个值，当且仅当它们的最大值与最小值之差不超过 `2k`。排序后用滑动窗口维护满足该条件的最大区间长度。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
