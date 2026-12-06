# 976. Largest Perimeter Triangle

[LeetCode](https://leetcode.com/problems/largest-perimeter-triangle/)

## 思路

升序排序后从最大值往前枚举三元组，第一个满足两边之和大于第三边的就是最大周长。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
