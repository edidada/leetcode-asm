# 2180. Count Integers With Even Digit Sum

[LeetCode](https://leetcode.com/problems/count-integers-with-even-digit-sum/)

## 思路

枚举 1 到 num 的每个整数，用除法和取余求出数位和，若为偶数则计数加一。

## 复杂度

- 时间：O(num · log num)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
