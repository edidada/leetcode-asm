# 1512. Number of Good Pairs

[LeetCode](https://leetcode.com/problems/number-of-good-pairs/)

## 思路

双重循环枚举所有满足 `i < j` 的下标对，若 `nums[i] == nums[j]` 则计数加一。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
