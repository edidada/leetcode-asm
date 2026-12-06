# 1558. Minimum Numbers of Function Calls to Make Target Array

[LeetCode](https://leetcode.com/problems/minimum-numbers-of-function-calls-to-make-target-array/)

## 思路

从全 0 数组构造 target：每个二进制位上的 1 需要一次 `+1` 操作，
而每次全局乘 2 可以同时推进所有元素。因此答案为所有元素的 1 的个数之和，
加上最大二进制位数减一（全局翻倍次数）。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
