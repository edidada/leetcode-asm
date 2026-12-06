# 2274. Maximum Consecutive Floors Without Special Floors

[LeetCode](https://leetcode.com/problems/maximum-consecutive-floors-without-special-floors/)

## 思路

把特殊楼层排序。排序后，连续普通楼层只可能出现在：

- `bottom` 到第一个特殊楼层之间；
- 两个相邻特殊楼层之间；
- 最后一个特殊楼层到 `top` 之间。

分别计算这些区间的长度并取最大值。空数组时直接返回 `top - bottom + 1`。

## 复杂度

- 时间：O(m log m)，m 为特殊楼层数量
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
