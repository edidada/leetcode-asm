# 3233. Find the Count of Numbers Which Are Not Special

[LeetCode](https://leetcode.com/problems/find-the-count-of-numbers-which-are-not-special/)

## 思路

特殊数恰好是某个质数 `p` 的平方。枚举 `p = 2 .. sqrt(r)`：

- 若 `p` 是质数且 `l <= p*p <= r`，特殊数计数加一；
- 最终答案 = `r - l + 1 - special`。

质数判定用试除法即可，`sqrt(1e9) < 31623`。

## 复杂度

- 时间：O(sqrt(r) * sqrt(sqrt(r)))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
