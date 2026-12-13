# 461. Hamming Distance

[LeetCode](https://leetcode.com/problems/hamming-distance/)

## 思路

两数异或后逐位右移统计 1 的个数。

## 复杂度

- 时间 O(1)（最多 32 位），空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
