# 1732. Find the Highest Altitude

[LeetCode](https://leetcode.com/problems/find-the-highest-altitude/)

## 思路

初始海拔为 0，按顺序累加 `gain` 得到每个点的海拔，并在遍历过程中维护最大值。起点海拔 0 也要参与比较。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
