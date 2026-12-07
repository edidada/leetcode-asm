# 2491. Divide Players Into Teams of Equal Skill

[LeetCode](https://leetcode.com/problems/divide-players-into-teams-of-equal-skill/)

## 思路

把技能值升序排序。为了让每队技能和相同，最优配对一定是首尾配对：
最小的与最大的、次小的与次大的，依此类推。先用第一对确定目标和
`skill[0] + skill[n-1]`，再检查每一对；全部相等时累加各对乘积，否则返回 -1。
奇数个元素直接无解。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
