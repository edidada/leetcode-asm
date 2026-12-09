# 3719. Longest Balanced Subarray I

[LeetCode](https://leetcode.com/problems/longest-balanced-subarray-i/)

## 思路

`n <= 1500`，可以 O(n²) 枚举所有子数组。对每个左端点用一个自增的「时间戳」写入标记数组，只有时间戳与当前一致才算该数值已在窗口中出现，从而在扩展右端点时 O(1) 判断「新的不同偶数/奇数」。

## 复杂度

- 时间：O(n²)
- 空间：O(max(nums))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
