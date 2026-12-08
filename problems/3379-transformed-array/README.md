# 3379. Transformed Array

[LeetCode](https://leetcode.com/problems/transformed-array/)

## 思路

对每个下标 `i`，把 `i + nums[i]` 映射回 `0..n-1`：

`result[i] = nums[((i + nums[i]) % n + n) % n]`

使用带符号取模并修正负数，即可 O(1) 处理每个位置。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
