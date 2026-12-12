# 933. Number of Recent Calls

[LeetCode](https://leetcode.com/problems/number-of-recent-calls/)

## 思路

用一个静态状态对象记录所有 ping 过的时间戳；每次 ping 顺带统计落在 `[t-3000, t]` 内的数量（时间戳单调递增，顺序扫描即可）。

## 复杂度

- 时间：每次 ping O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
