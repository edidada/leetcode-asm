# 899. Orderly Queue

[LeetCode](https://leetcode.com/problems/orderly-queue/)

## 思路

`k >= 2` 时可以把任意字符挪到任意位置，等价于对字符串整体排序；`k == 1` 时只能做循环位移，枚举所有轮转取字典序最小者。

## 复杂度

- 时间：k=1 为 O(n²)，k≥2 为 O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
