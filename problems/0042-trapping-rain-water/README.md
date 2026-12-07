# 42. Trapping Rain Water

[LeetCode](https://leetcode.com/problems/trapping-rain-water/)

## 思路

双指针从两端向中间推进，维护左右最高柱高，每次处理较矮的一侧并累加可蓄水量。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
