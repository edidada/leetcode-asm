# 495. Teemo Attacking

[LeetCode](https://leetcode.com/problems/teemo-attacking/)

## 思路

相邻两次攻击的覆盖区间取 min(duration, 间隔)，末尾再补一个完整 duration。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
