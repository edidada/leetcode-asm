# 1128. Number of Equivalent Domino Pairs

[LeetCode](https://leetcode.com/problems/number-of-equivalent-domino-pairs/)

## 思路

每块多米诺先规范化成 (min, max)，用 10*min+max 作键（1..9 范围内唯一）；顺序扫描时把已出现的同键数量累加到答案，再把计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
