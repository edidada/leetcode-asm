# 2167. Minimum Time to Remove All Cars Containing Illegal Goods

[LeetCode](https://leetcode.com/problems/minimum-time-to-remove-all-cars-containing-illegal-goods/)

## 思路

如果只从左侧清除，代价等于最后一个 `1` 的下标加 1；如果只从右侧清除，代价等于 `n - 第一个 1 的下标`。更一般地，可以选择一个分割点：分割点左侧的 `1` 全部从左边清除，右侧的 `1` 全部从右边清除。枚举相邻两个 `1` 之间的分割点：

`cost = (前一个 1 的位置 + 1) + (n - 当前 1 的位置)`

再与两种单侧方案取最小值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
