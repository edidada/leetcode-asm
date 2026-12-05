# 3683. Earliest Time to Finish One Task

[LeetCode](https://leetcode.com/problems/earliest-time-to-finish-one-task/)

## 思路

每个任务相互独立，任务 `i` 的完成时间是 `start[i] + duration[i]`。遍历所有任务，取完成时间的最小值即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
