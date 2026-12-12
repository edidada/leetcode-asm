# 1041. Robot Bounded In Circle

[LeetCode](https://leetcode.com/problems/robot-bounded-in-circle/)

## 思路

只跑一遍指令，然后看终态：

- 回到原点 → 轨迹必然循环；
- 朝向不是正北（左转或右转了 90/180/270 度）→ 下一轮会拐回去，轨迹仍被限制在有限区域；
- 既不在原点又仍朝北 → 每轮都朝同一方向平移一格，越走越远，不循环。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。