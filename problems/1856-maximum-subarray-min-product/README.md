# 1856. Maximum Subarray Min-Product

[LeetCode](https://leetcode.com/problems/maximum-subarray-min-product/)

## 思路

维护一个单调递增栈，栈中保存下标。遍历到下标 `i`（最后再补一个高度为 0 的哨兵）时，
不断弹出栈顶元素 `j`，此时以 `nums[j]` 为最小值的最大区间就是
`(新的栈顶 + 1, i)`。用前缀和求出该区间和，与 `nums[j]` 相乘即可更新答案。
所有乘积先用 64 位整数比较，最后对 `10^9 + 7` 取模。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
