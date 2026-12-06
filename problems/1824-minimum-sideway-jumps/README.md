# 1824. Minimum Sideway Jumps

[LeetCode](https://leetcode.com/problems/minimum-sideway-jumps/)

## 思路

三车道动态规划。`dp[lane]` 表示到达当前位置时处于该车道的最少侧跳次数，起点在车道 2，故初值为 `[1, 0, 1]`。逐位置处理：若该位置某车道有障碍，先把该车道代价置为无穷大；然后在未被阻塞的车道上做侧跳松弛（重复两次即可覆盖三条车道）。答案为最后一列三个车道的最小值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
