# 239. Sliding Window Maximum

[LeetCode](https://leetcode.com/problems/sliding-window-maximum/)

## 思路

单调递减双端队列存下标，队首即窗口最大值，过期下标从队首弹出。

## 复杂度

- 时间：O(n)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
