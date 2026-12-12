# 812. Largest Triangle Area

[LeetCode](https://leetcode.com/problems/largest-triangle-area/)

## 思路

三点叉积的绝对值等于两倍面积。枚举所有三元组取最大叉积，最后除以 2。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
