# 2798. Number of Employees Who Met the Target

[LeetCode](https://leetcode.com/problems/number-of-employees-who-met-the-target/)

## 思路

遍历 `hours` 数组，统计满足 `hours[i] >= target` 的元素个数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
