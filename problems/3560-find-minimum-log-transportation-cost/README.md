# 3560. Find Minimum Log Transportation Cost

[LeetCode](https://leetcode.com/problems/find-minimum-log-transportation-cost/)

## 思路

两根原木长度分别为 `n`、`m`，三辆卡车容量都为 `k`。若两根都不超过 `k`，直接装车，花费为 0。否则只需把较长的一根切成 `k` 和 `x-k` 两段，总花费为 `k * (x-k)`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
