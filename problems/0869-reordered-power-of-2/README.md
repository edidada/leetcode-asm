# 869. Reordered Power of 2

[LeetCode](https://leetcode.com/problems/reordered-power-of-2/)

## 思路

数字重排不改变“各十进制数字的出现次数”。把 n 的数字计数与 2^0 … 2^30 的数字计数逐一比较，一致即返回 true。

## 复杂度

- 时间：O(31×log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
