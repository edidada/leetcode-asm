# 1953. Maximum Number of Weeks for Which You Can Work

[LeetCode](https://leetcode.com/problems/maximum-number-of-weeks-for-which-you-can-work/)

## 思路

相邻两周不能做同一个项目，因此除最大项目外的其余项目（数量为 `rest`）最多能隔开 `rest + 1` 个最大项目的任务：

- 若 `max > rest + 1`，最大项目做不完，答案为 `2 * rest + 1`；
- 否则所有任务都能完成，答案为总和。

统计总和与最大值即可，注意使用 64 位避免溢出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
