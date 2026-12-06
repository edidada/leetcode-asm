# 3523. Make Array Non-decreasing

[LeetCode](https://leetcode.com/problems/make-array-non-decreasing/)

## 思路

贪心分块：维护当前块最大值，元素不小于它时另起一块，否则并入当前块，块数即答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
