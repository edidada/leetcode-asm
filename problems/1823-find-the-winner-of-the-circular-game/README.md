# 1823. Find the Winner of the Circular Game

[LeetCode](https://leetcode.com/problems/find-the-winner-of-the-circular-game/)

## 思路

经典约瑟夫环。设 `f(i)` 为剩 `i` 个人时赢家的 0 基下标，则
`f(1) = 0`，`f(i) = (f(i-1) + k) % i`。迭代到 `i = n` 后加 1 即为 1 基编号。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
