# 1827. Minimum Operations to Make the Array Increasing

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-array-increasing/)

## 思路

从左到右贪心处理：为了代价最小，当前元素只需比前一个元素大 1。若当前元素大于
前一个元素则保持不变，否则把它抬高到 `prev + 1`，增加量累加到答案。这样不会
影响后续元素的最优性。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
