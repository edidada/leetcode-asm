# 1798. Maximum Number of Consecutive Values You Can Make

[LeetCode](https://leetcode.com/problems/maximum-number-of-consecutive-values-you-can-make/)

## 思路

把硬币升序排序。假设当前已经能连续构造出 `[0, reach]` 的所有值，下一枚硬币为 `x`：

- 若 `x <= reach + 1`，则用这枚硬币可以把区间扩展为 `[0, reach + x]`；
- 否则 `reach + 1` 无法构造，后面更大的硬币也无济于事，直接停止。

最终可构造的连续整数个数为 `reach + 1`（包含 0）。

## 复杂度

- 时间：O(n + V)（V = 40000，计数排序）
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
