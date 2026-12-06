# 1509. Minimum Difference Between Largest and Smallest Value in Three Moves

[LeetCode](https://leetcode.com/problems/minimum-difference-between-largest-and-smallest-value-in-three-moves/)

## 思路

三次修改可以任意改变 3 个元素。要让剩余元素的最大值与最小值之差最小，
最优做法一定是从两端共删除 3 个元素。排序后只需检查四种情况：

- 删除最大的 3 个：`nums[n-4] - nums[0]`
- 删除最大的 2 个和最小的 1 个：`nums[n-3] - nums[1]`
- 删除最大的 1 个和最小的 2 个：`nums[n-2] - nums[2]`
- 删除最小的 3 个：`nums[n-1] - nums[3]`

实现中不整体排序，而是线性维护最小的 4 个和最大的 4 个元素。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
