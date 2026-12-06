# 1891. Cutting Ribbons

[LeetCode](https://leetcode.com/problems/cutting-ribbons/)

## 思路

二分答案：设每条丝带切出的段长度都为 `L`，则第 `i` 条能切出
`ribbons[i] / L` 段。若所有丝带的总段数不小于 `k`，说明 `L` 可行。

二分可行长度的最大值。下界为 1，上界为最长丝带长度。若连长度 1 都无法凑出 `k`
段，则答案为 0。

## 复杂度

- 时间：O(n log(maxLen))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
