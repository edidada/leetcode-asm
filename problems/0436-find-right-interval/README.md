# 436. Find Right Interval

[LeetCode](https://leetcode.com/problems/find-right-interval/)

## 思路

区间数量不大时直接两重循环：对每个区间 i 记录 `end = intervals[i][1]`，再扫描所有区间 j，在 `start_j >= end_i` 中挑 `start_j` 最小者（并列取先出现的），写入结果数组；不存在则填 -1。

## 复杂度

- 时间：O(n²)
- 空间：O(n) 静态结果数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
