# 2592. Maximize Greatness of an Array

[LeetCode](https://leetcode.com/problems/maximize-greatness-of-an-array/)

## 思路

重排 `nums` 得到 `perm`，greatness 是满足 `perm[i] < nums[i]` 的位置个数。排序后用双指针贪心匹配：

- `i` 指向当前需要被“超过”的位置；
- `j` 向后寻找第一个严格大于 `nums[i]` 的元素，找到就匹配并让 `i` 前进；
- 匹配数量就是最大 greatness。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
