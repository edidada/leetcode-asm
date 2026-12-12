# 4134. K-Step Array Simulation

[LeetCode](https://leetcode.com/problems/k-step-array-simulation/)

## 思路

每一轮的更新只依赖上一轮的数组，因此用两份缓冲区交替读写：先按上一轮的值判断「严格大于左邻 +1」「不大于右邻 -1」，写进另一份缓冲区，再交换指针。重复 k 轮后拷到输出数组。

## 复杂度

- 时间：O(n * k)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
