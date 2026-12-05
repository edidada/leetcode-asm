# 3360. Stone Removal Game

[LeetCode](https://leetcode.com/problems/stone-removal-game/)

## 思路

Alice 先移除 10 块，Bob 移除 9 块，之后交替递减 1。循环模拟，
无法完成当前轮所需数量时停止，最后一步由 Alice 完成则她获胜。

## 复杂度

- 时间：O(√n)（移除数量为递减等差数列）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
