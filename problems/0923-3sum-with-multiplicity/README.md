# 923. 3Sum With Multiplicity

[LeetCode](https://leetcode.com/problems/3sum-with-multiplicity/)

## 思路

值域固定在 `0..100`：先统计每个值的出现次数，再枚举 `a ≤ b ≤ c` 且 `a+b+c = target`，用组合数计算方案数：三者不同为乘积，两同一异为 `C(n,2)·m`，三者相同为 `C(n,3)`。

## 复杂度

- 时间：O(n + 101³)
- 空间：O(101)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
