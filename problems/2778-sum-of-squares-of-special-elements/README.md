# 2778. Sum of Squares of Special Elements

[LeetCode](https://leetcode.com/problems/sum-of-squares-of-special-elements/)

## 思路

按下标 1 到 n 遍历，若 `n % i == 0`（即 i 整除 n），把 `nums[i-1]` 的平方累加到答案中。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
