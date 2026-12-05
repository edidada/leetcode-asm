# 1137. N-th Tribonacci Number

[LeetCode](https://leetcode.com/problems/n-th-tribonacci-number/)

## 思路

按定义迭代计算：初始 `T0 = 0`、`T1 = 1`、`T2 = 1`，每次用前三个数之和更新窗口，只保留三个变量。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
