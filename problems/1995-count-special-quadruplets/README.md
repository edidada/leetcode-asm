# 1995. Count Special Quadruplets

[LeetCode](https://leetcode.com/problems/count-special-quadruplets/)

## 思路

直接枚举所有满足 `i < j < k < l` 的下标组合，判断前三项之和是否等于第四项。由于数据范围很小，四重循环即可。

## 复杂度

- 时间：O(n^4)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
