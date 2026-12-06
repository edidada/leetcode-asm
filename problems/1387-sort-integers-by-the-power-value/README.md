# 1387. Sort Integers by The Power Value

[LeetCode](https://leetcode.com/problems/sort-integers-by-the-power-value/)

## 思路

对区间 `[lo, hi]` 中的每个数模拟 Collatz 过程：

- 偶数除以 2；
- 奇数变成 `3x + 1`；
- 直到变成 1，记录操作次数作为 power。

把所有数和对应的 power 存入静态数组，然后按 `(power, 数值)` 做选择排序。
只需选出前 k 个，最终返回第 k 小的数。

## 复杂度

- 时间：O(n log V + n · k)，n = hi - lo + 1
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
