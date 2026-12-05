# 3467. Transform Array by Parity

[LeetCode](https://leetcode.com/problems/transform-array-by-parity/)

## 思路

扫描两遍数组：第一遍把所有偶数按原顺序写入结果，第二遍把所有奇数按原顺序写入结果。结果保存在静态缓冲区中。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定大小的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
