# 2869. Minimum Operations to Collect Elements

[LeetCode](https://leetcode.com/problems/minimum-operations-to-collect-elements/)

## 思路

每次操作只能取走数组末尾的元素，所以从后往前扫描，用一个标记数组记录 `1..k` 中哪些数字已经出现。当 `1..k` 全部出现时，当前已经取走的元素个数就是最少操作次数。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
