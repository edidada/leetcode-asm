# 3751. Total Waviness of Numbers in Range I

[LeetCode](https://leetcode.com/problems/total-waviness-of-numbers-in-range-i/)

## 思路

范围上界只有 `1e5`，直接枚举每个数并拆位：内部数字若严格大于两侧为波峰，严格小于两侧为波谷，累加即得总波动度。

## 复杂度

- 时间：O((num2 - num1) · 位数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
