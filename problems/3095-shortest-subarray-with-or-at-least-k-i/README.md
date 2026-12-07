# 3095. Shortest Subarray With OR at Least K I

[LeetCode](https://leetcode.com/problems/shortest-subarray-with-or-at-least-k-i/)

## 思路

枚举子数组的左端点，向右扩展并累加按位或。第一次满足 OR >= k 时，当前长度就是该左端点下的最短长度，更新答案后换下一个左端点。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
