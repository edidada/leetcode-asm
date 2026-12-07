# 2698. Find the Punishment Number of an Integer

[LeetCode](https://leetcode.com/problems/find-the-punishment-number-of-an-integer/)

## 思路

对每个 `i`，把 `i * i` 的十进制数字串回溯切分成若干段，判断是否存在一种切分使得各段之和等于 `i`。由于每段都是非负整数，当前和超过 `i` 时可以提前剪枝。满足条件时把 `i * i` 累加到答案。

## 复杂度

- 时间：O(n * 2^d)，`d` 为平方数的位数
- 空间：O(d)（递归栈）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
