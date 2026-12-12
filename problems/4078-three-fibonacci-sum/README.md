# 4078. Three Fibonacci Sum

[LeetCode](https://leetcode.com/problems/three-fibonacci-sum/)

## 思路

连续三项之和恒等于 `2 * F(k+2)`，所以先判偶数，再看 `n/2` 是否落在斐波那契数列里。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
