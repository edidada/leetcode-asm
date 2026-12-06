# 1228. Missing Number In Arithmetic Progression

[LeetCode](https://leetcode.com/problems/missing-number-in-arithmetic-progression/)

## 思路

题目保证被移除的数不是首项或末项，所以数组中的最小值与最大值就是完整等差数列的首末项。
完整数列长度为 `arrSize + 1`，其和可以用首末项平均值乘以长度得到；
再减去数组中所有元素之和，差就是缺失的数字。该方法不依赖输入顺序。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
