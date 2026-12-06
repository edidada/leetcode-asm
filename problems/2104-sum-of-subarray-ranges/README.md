# 2104. Sum of Subarray Ranges

[LeetCode](https://leetcode.com/problems/sum-of-subarray-ranges/)

## 思路

枚举子数组起点 `i`，向右扩展终点 `j`，在扩展过程中同时维护当前子数组的最小值与最大值，累加 `max - min`。结果用 64 位保存。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
