# 3890. Integers With Multiple Sum of Two Cubes

[LeetCode](https://leetcode.com/problems/integers-with-multiple-sum-of-two-cubes/)

## 思路

按 `b` 从小到大的顺序枚举 `a <= b`，只把 `a^3 + b^3 <= n` 的和写进表；全部枚举完排序，再按值分组统计次数，出现至少两次的值收集为答案。

## 复杂度

- 时间：O(n^(2/3) log n)
- 空间：O(n^(2/3))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
