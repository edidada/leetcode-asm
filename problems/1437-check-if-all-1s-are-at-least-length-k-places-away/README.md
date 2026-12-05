# 1437. Check If All 1's Are at Least Length K Places Away

[LeetCode](https://leetcode.com/problems/check-if-all-1s-are-at-least-length-k-places-away/)

## 思路

扫描数组，记录上一个 `1` 的下标。每遇到一个新的 `1`，计算它与上一个 `1` 之间隔了多少个位置，若小于 `k` 就返回 `false`；否则更新下标。扫描结束返回 `true`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
