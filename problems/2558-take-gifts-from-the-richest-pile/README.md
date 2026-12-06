# 2558. Take Gifts From the Richest Pile

[LeetCode](https://leetcode.com/problems/take-gifts-from-the-richest-pile/)

## 思路

每轮取最大的一堆并替换为它的整数平方根，最大值降到 1 后提前结束累加。

## 复杂度

- 时间：O(k * n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
