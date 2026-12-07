# 2708. Maximum Strength of a Group

[LeetCode](https://leetcode.com/problems/maximum-strength-of-a-group/)

## 思路

非零元素全部相乘：

- 负数个数为偶数时，乘积即为最大强度；
- 负数个数为奇数时，去掉绝对值最小的负数；
- 没有非零元素，或只剩一个负的「非零元素」且存在 0 时，答案为 0；
- 单个元素直接返回该元素。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
