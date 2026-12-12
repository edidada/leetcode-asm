# 3847. Find the Score Difference in a Game

[LeetCode](https://leetcode.com/problems/find-the-score-difference-in-a-game/)

## 思路

顺序模拟：得分为奇数则交换攻守；用 `1..6` 计数器判定第 6、12… 局再交换一次；随后把得分累加给当前进攻方，最后返回两方之差。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
