# 874. Walking Robot Simulation

[LeetCode](https://leetcode.com/problems/walking-robot-simulation/)

## 思路

把障碍物坐标编码成 64 位整数 `(x+10000)*20001 + (y+10000)` 并排序，模拟时每一步用二分查找判断目标格是否被占用；撞墙就停在原地换下一条指令。

## 复杂度

- 时间：O(n log k + 总步数·log k)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
