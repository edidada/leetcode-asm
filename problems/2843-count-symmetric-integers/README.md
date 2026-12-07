# 2843. Count Symmetric Integers

[LeetCode](https://leetcode.com/problems/count-symmetric-integers/)

## 思路

枚举 `[low, high]` 中的每个整数，把它的数字从低位到高位拆到栈上。如果位数是奇数，直接跳过；否则分别求前一半和后一半的数字和，相等则答案加一。

## 复杂度

- 时间：O((high - low) log high)
- 空间：O(log high)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
