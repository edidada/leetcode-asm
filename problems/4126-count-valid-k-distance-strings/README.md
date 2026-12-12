# 4126. Count Valid K-Distance Strings

[LeetCode](https://leetcode.com/problems/count-valid-k-distance-strings/)

## 思路

把下标按 i mod k 分成若干条链，链内相邻字符必须不同：每条链首有 26 种选择，其余位置各 25 种。链数 = min(n, k)，链首以外字符数 = n - min(n, k)，答案为 26^min(n,k) * 25^(n-min(n,k)) mod 1e9+7。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
