# 149. Max Points on a Line

[LeetCode](https://leetcode.com/problems/max-points-on-a-line/)

## 思路

枚举点对求方向，叉积判定共线

## 复杂度

- 时间 O(n³)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
