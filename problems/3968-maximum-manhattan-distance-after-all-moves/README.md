# 3968. Maximum Manhattan Distance After All Moves

[LeetCode](https://leetcode.com/problems/maximum-manhattan-distance-after-all-moves/)

## 思路

先统计 U/D/L/R 与下划线数量，下划线可以全部补到已经占优的轴上，故答案 = `|U-D| + |L-R| + count(

## 复杂度

- 时间：_)`。
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
