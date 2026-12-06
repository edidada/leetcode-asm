# 1496. Path Crossing

[LeetCode](https://leetcode.com/problems/path-crossing/)

## 思路

从原点出发，用哈希表记录访问过的坐标。每走一步更新坐标，若新坐标已经出现过，说明路径发生了交叉。

## 复杂度

- 时间：O(n)（期望）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
