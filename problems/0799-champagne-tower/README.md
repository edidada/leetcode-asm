# 799. Champagne Tower

[LeetCode](https://leetcode.com/problems/champagne-tower/)

## 思路

把第 0 行倒满 1，每行只模拟前 `row+1` 个杯子，富余部分（`>1`）对半流到下一行。目标行取 `min(1, 值)`。

## 复杂度

- 时间：O(query_row²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
