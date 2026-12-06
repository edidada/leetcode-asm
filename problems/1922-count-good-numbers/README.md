# 1922. Count Good Numbers

[LeetCode](https://leetcode.com/problems/count-good-numbers/)

## 思路

长度为 `n` 的数字串，下标从 `0` 开始：

- 偶数下标（`0, 2, 4, ...`）共 `(n + 1) / 2` 个，每个可放 `0, 2, 4, 6, 8` 共 5 种；
- 奇数下标共 `n / 2` 个，每个可放 `2, 3, 5, 7` 共 4 种。

答案即 `5^((n+1)/2) * 4^(n/2) mod 1e9+7`。用快速幂逐位平方式计算，乘法结果仍在 64 位范围内。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
