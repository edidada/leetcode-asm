# 2595. Number of Even and Odd Bits

[LeetCode](https://leetcode.com/problems/number-of-even-and-odd-bits/)

## 思路

从最低位开始逐位检查 `n`，用位下标 `i` 判断该位属于偶数位还是奇数位。若当前位为 1，则对应计数器加一。返回静态数组 `[even, odd]` 并设置 `returnSize = 2`。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
