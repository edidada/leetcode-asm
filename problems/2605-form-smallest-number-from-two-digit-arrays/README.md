# 2605. Form Smallest Number From Two Digit Arrays

[LeetCode](https://leetcode.com/problems/form-smallest-number-from-two-digit-arrays/)

## 思路

先用双重循环查找两个数组中最小的公共数字，若存在直接返回（一位数一定最小）。否则分别求两个数组的最小值，把较小者放在十位、较大者放在个位，得到最小的两位数。

## 复杂度

- 时间：O(n * m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
