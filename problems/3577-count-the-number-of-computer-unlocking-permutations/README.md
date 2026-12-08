# 3577. Count the Number of Computer Unlocking Permutations

[LeetCode](https://leetcode.com/problems/count-the-number-of-computer-unlocking-permutations/)

## 思路

电脑 0 已解锁。对任意 `i >= 1`，只要能通过密码解锁，就必须有 `complexity[i] > complexity[0]`；一旦存在 `complexity[i] <= complexity[0]` 就无法全部解锁，返回 0。否则除 0 外的 `n-1` 台电脑可以任意排列，答案为 `(n-1)!` 模 `1e9+7`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
