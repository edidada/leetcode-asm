# 4088. Difference Between Peaks and Valleys

[LeetCode](https://leetcode.com/problems/difference-between-peaks-and-valleys/)

## 思路

只扫描 `1..n-2`，按「严格大于两侧」与「严格小于两侧」分别累加峰值与谷值，最后返回两者之差。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
