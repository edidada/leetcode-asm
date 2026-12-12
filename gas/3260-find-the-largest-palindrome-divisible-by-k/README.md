# 3260. Find the Largest Palindrome Divisible by K（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-largest-palindrome-divisible-by-k/)

## 思路

按 `k` 分类构造长度为 `n` 的最大回文串：

- `k = 1, 3, 9`：全 9；
- `k = 2`：两端放 8，中间全 9；
- `k = 4`：两端和次两端放 8，中间全 9（注意 n 很小时的特判）；
- `k = 5`：两端放 5，中间全 9；
- `k = 6`：`n<=2` 时全为 6；奇数长度构造
  `8 + 9^l + 8 + 9^l + 8`（`l=n/2-1`），偶数长度构造
  `8 + 9^l + 77 + 9^l + 8`（`l=n/2-2`）；
- `k = 8`：两端各 3 位放 8，中间全 9（n < 3 特判）；
- `k = 7`：先全 9，计算当前值模 7 的余数，在中心对称位置
  （偶数长度是两个中心位，奇数长度是正中心）减掉最小的 `d`，
  使整体模 7 为 0。中心位置越靠后，数值改变越小，因此最优。

整个构造是 O(n) 的，结果写入静态缓冲区并返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
