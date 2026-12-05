# 1550. Three Consecutive Odds

[LeetCode](https://leetcode.com/problems/three-consecutive-odds/)

## 思路

一次扫描数组，维护当前连续奇数的长度：遇到奇数加一，遇到偶数清零；长度达到 3 时立即返回 `true`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
