# 1482. Minimum Number of Days to Make m Bouquets（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-days-to-make-m-bouquets/)

## 思路

答案具有单调性：等待天数越大，能开的花越多，因此二分天数。

判定函数：顺次扫描，遇到已开的花就累计连续长度，凑满 `k` 就清零并计一束，遇到未开的花把连续长度清零。束数达到 `m` 即可行。

若 `m * k > n` 直接返回 `-1`。二分范围取 `[min(bloomDay), max(bloomDay)]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log maxDay)
- 空间：O(1)

参数说明：`m` 在 `edx`，`k` 在 `ecx`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
