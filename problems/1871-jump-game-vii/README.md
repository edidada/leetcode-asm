# 1871. Jump Game VII

[LeetCode](https://leetcode.com/problems/jump-game-vii/)

## 思路

设 `reach[i]` 表示能否到达位置 `i`。从 `i` 可以跳到区间
`[i + minJump, i + maxJump]` 内的任意 `'0'` 位置。

从左到右扫描，用滑动窗口维护当前可落点区间
`[i - maxJump, i - minJump]` 内可达位置的个数：进入位置 `i` 时加入
`reach[i - minJump]`，移除 `reach[i - maxJump - 1]`。若 `s[i] == '0'`
且窗口计数大于 0，则 `reach[i] = true`。最后返回 `reach[n-1]`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
