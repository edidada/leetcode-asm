# 1539. Kth Missing Positive Number

[LeetCode](https://leetcode.com/problems/kth-missing-positive-number/)

## 思路

顺序扫描递增数组，维护上一个已出现的数字 `prev`。对每个 `arr[i]`，区间 `(prev, arr[i])` 中的缺失数量为 `arr[i] - prev - 1`；若第 k 个缺失值落在这个区间，答案为 `prev + k`，否则减去该区间缺失数继续向后找。扫描结束后答案为 `prev + k`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
