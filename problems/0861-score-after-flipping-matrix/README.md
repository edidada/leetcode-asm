# 861. Score After Flipping Matrix

[LeetCode](https://leetcode.com/problems/score-after-flipping-matrix/)

## 思路

高位权重最大，所以先用翻转行把所有行首变成 1；之后每一列独立选择“翻转该列”或“不翻转”，取 1 的个数较多的方案，按二进制权重累加。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
