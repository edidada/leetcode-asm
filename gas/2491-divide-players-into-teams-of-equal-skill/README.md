# 2491. Divide Players Into Teams of Equal Skill（GAS 版）

[LeetCode](https://leetcode.com/problems/divide-players-into-teams-of-equal-skill/)

## 思路

把技能值升序排序。为了让每队技能和相同，最优配对一定是首尾配对：
最小的与最大的、次小的与次大的，依此类推。先用第一对确定目标和
`skill[0] + skill[n-1]`，再检查每一对；全部相等时累加各对乘积，否则返回 -1。
奇数个元素直接无解。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

