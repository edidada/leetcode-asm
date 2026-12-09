# 1436. Destination City

[LeetCode](https://leetcode.com/problems/destination-city/)

## 思路

每对 `[A, B]` 中 B 是终点候选；只要某个候选从未出现在任何一对的第一列，它就是唯一终点。

## 复杂度

- 时间：O(n^2 * L)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
