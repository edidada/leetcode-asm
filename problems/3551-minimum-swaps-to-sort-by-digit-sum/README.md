# 3551. Minimum Swaps to Sort by Digit Sum

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-sort-by-digit-sum/)

## 思路

先计算每个元素的数位和，再按下标数组按 `(数位和, 数值)` 排序。

排序后的下标数组定义了一个置换：位置 `i` 期望放入原下标 `idx[i]`。把这个置换分解为若干个循环，长度为 `L` 的循环需要 `L - 1` 次交换，因此答案是所有循环的 `(长度 - 1)` 之和。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
