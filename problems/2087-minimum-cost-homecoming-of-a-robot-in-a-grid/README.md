# 2087. Minimum Cost Homecoming of a Robot in a Grid

[LeetCode](https://leetcode.com/problems/minimum-cost-homecoming-of-a-robot-in-a-grid/)

## 思路

机器人只会向上/下、左/右移动，任何不绕路的路径经过的行和列都相同。因此分别累加起点到终点之间（不含起点所在行/列）的行费用与列费用即可。

## 复杂度

- 时间：O(m + n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
