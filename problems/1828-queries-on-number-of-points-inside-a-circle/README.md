# 1828. Queries on Number of Points Inside a Circle

[LeetCode](https://leetcode.com/problems/queries-on-number-of-points-inside-a-circle/)

## 思路

数据规模较小，直接对每个查询枚举所有点，计算点到圆心的平方距离并与半径平方比较，满足 `dx*dx + dy*dy <= r*r` 即计入答案。所有运算均为整数。

## 复杂度

- 时间：O(pointsSize × queriesSize)
- 空间：O(1)（返回数组除外）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
