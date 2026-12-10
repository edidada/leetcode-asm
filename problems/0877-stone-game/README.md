# 877. Stone Game

[LeetCode](https://leetcode.com/problems/stone-game/)

## 思路

堆数为偶数时，所有奇数下标的堆与偶数下标的堆各占一半。先手第一步就能锁定总和较大的那一组（用两端通吃的方式），且每轮总能把局面维持在该组内，因此先手必胜。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
