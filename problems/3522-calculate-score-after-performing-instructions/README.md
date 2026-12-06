# 3522. Calculate Score After Performing Instructions

[LeetCode](https://leetcode.com/problems/calculate-score-after-performing-instructions/)

## 思路

按指令模拟：add 累加后前进一格，jump 跳到 i+values[i]，遇到重复访问或越界即停止。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
