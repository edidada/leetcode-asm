# 2461. Maximum Sum of Distinct Subarrays With Length K

[LeetCode](https://leetcode.com/problems/maximum-sum-of-distinct-subarrays-with-length-k/)

## 思路

用滑动窗口维护长度不超过 `k` 的区间。数组 `counts` 记录窗口内每个值出现的次数，
变量 `distinct` 记录窗口内不同值的个数。窗口长度达到 `k` 且 `distinct == k` 时，
用当前窗口和更新答案。

## 复杂度

- 时间：O(n)
- 空间：O(V)，V 为元素值域

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
