# 452. Minimum Number of Arrows to Burst Balloons

[LeetCode](https://leetcode.com/problems/minimum-number-of-arrows-to-burst-balloons/)

## 思路

区间按右端点升序（插入排序）后贪心：第一支箭放在第一个区间的右端点，之后只要下一个区间的左端点不超过当前箭的位置就仍能被这一箭打穿，否则新增一箭并把位置更新为该区间右端点。

## 复杂度

- 时间：O(n²)（插入排序）
- 空间：O(n) 静态数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
