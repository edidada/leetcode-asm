# 3568. Minimum Moves to Clean the Classroom

[LeetCode](https://leetcode.com/problems/minimum-moves-to-clean-the-classroom/)

## 思路

BFS 状态为 `(位置, 垃圾位掩码, 剩余能量)`。每走一步能量减 1，不能穿过 `'X'`，走到 `'R'` 时能量恢复满值，走到 `'L'` 时把对应比特加入掩码。第一次弹出掩码全 1 的状态时的距离就是答案。若队列耗尽仍未收集完，返回 -1。

## 复杂度

- 时间：O(rows × cols × 2^L × energy)
- 空间：O(rows × cols × 2^L × energy)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
