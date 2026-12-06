# 2012. Sum of Beauty in the Array

[LeetCode](https://leetcode.com/problems/sum-of-beauty-in-the-array/)

## 思路

对每个位置 i：

- 若 `nums[i]` 严格大于左侧所有元素，且严格小于右侧所有元素，beauty 为 2；
- 否则若 `nums[i-1] < nums[i] < nums[i+1]`，beauty 为 1；
- 否则为 0。

用前缀最大值和后缀最小值即可 O(1) 判定全局条件。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
