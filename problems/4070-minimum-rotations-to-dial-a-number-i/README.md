# 4070. Minimum Rotations to Dial a Number I

[LeetCode](https://leetcode.com/problems/minimum-rotations-to-dial-a-number-i/)

## 思路

圆盘上两数字间最短距离为 `min(|a-b|, 10-|a-b|)`，指针初始在 0，逐位累加。

## 复杂度

- 时间：O(|s|)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
