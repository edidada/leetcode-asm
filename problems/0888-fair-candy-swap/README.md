# 888. Fair Candy Swap

[LeetCode](https://leetcode.com/problems/fair-candy-swap/)

## 思路

两堆总和之差的一半就是需要交换的差值，枚举 alice 的每块糖在 bob 中线性查找对应值。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
