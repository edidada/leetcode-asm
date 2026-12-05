# 2379. Minimum Recolors to Get K Consecutive Black Blocks

[LeetCode](https://leetcode.com/problems/minimum-recolors-to-get-k-consecutive-black-blocks/)

## 思路

任何长度为 `k` 的连续区间要变成全黑，需要把其中的白色块 `W` 全部染色。用固定长度 `k` 的滑动窗口统计 `W` 的数量，维护最小值即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
