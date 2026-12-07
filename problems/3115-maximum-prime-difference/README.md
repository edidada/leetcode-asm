# 3115. Maximum Prime Difference

[LeetCode](https://leetcode.com/problems/maximum-prime-difference/)

## 思路

从左往右找到第一个素数下标，从右往左找到最后一个素数下标，两者之差就是最大距离。

## 复杂度

- 时间：O(n√M)，M 为数组中的最大值
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
