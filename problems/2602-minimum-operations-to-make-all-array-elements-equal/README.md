# 2602. Minimum Operations to Make All Array Elements Equal

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-all-array-elements-equal/)

## 思路

对数组排序并构造前缀和。对每个查询 `q`，二分出第一个 `>= q` 的下标 `idx`：

- 左侧 `idx` 个元素都小于 `q`，代价为 `q * idx - pre[idx]`；
- 右侧 `n - idx` 个元素都不小于 `q`，代价为 `(pre[n] - pre[idx]) - (n - idx) * q`。

两部分相加即为该查询答案。

## 复杂度

- 时间：O((n + q) log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
