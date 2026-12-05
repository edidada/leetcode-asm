# 1534. Count Good Triplets

[LeetCode](https://leetcode.com/problems/count-good-triplets/)

## 思路

三重循环枚举所有满足 `i < j < k` 的下标组合，逐个检查三个绝对值条件，满足则计数加一。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
