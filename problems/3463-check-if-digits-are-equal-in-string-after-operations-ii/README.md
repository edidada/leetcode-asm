# 3463. Check if Digits Are Equal in String After Operations II

[LeetCode](https://leetcode.com/problems/check-if-digits-are-equal-in-string-after-operations-ii/)

## 思路

连续做 `(a + b) % 10` 相当于用帕斯卡三角的系数加权。设 `N = len - 2`，最终两个数字为

- `f0 = Σ C(N, i) * d[i]`
- `f1 = Σ C(N, i) * d[i+1]`

只需要模 10 的结果。分别用 Lucas 定理计算模 2 和模 5 的系数，累加后再用 CRT 合并即可。模 2 时 `C(N,i)` 为奇数当且仅当 `i` 是 `N` 的二进制子集。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
