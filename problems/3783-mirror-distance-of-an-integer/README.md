# 3783. Mirror Distance of an Integer

[LeetCode](https://leetcode.com/problems/mirror-distance-of-an-integer/)

## 思路

逐位取余并累乘 10 得到 `reverse(n)`，再返回 `abs(n - reverse(n))`。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
