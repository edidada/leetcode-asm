# 3866. First Unique Even Element

[LeetCode](https://leetcode.com/problems/first-unique-even-element/)

## 思路

堆排序后按值分块记录 `(值, 频次)`，再按原数组顺序扫描：跳过奇数，对偶数二分定位频次，频次为 1 即答案。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
