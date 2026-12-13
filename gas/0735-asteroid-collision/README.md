# 735. Asteroid Collision

[LeetCode](https://leetcode.com/problems/asteroid-collision/)

## 思路

用数组当栈从左到右处理：只有当栈顶向右（正）且当前向左（负）时才碰撞，比较绝对值决定谁消失；相等时双方同时消失。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
