# 1769. Minimum Number of Operations to Move All Balls to Each Box

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-move-all-balls-to-each-box/)

## 思路

对每个盒子，答案是所有球到它的距离之和。从左到右扫描时，维护左侧球数 `cnt` 和
左侧球到当前位置的距离和，移动一格时该距离和增加 `cnt`；右侧同理反向再扫一遍，
两部分相加即为答案。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
