# 2098. Subsequence of Size K With the Largest Even Sum

[LeetCode](https://leetcode.com/problems/subsequence-of-size-k-with-the-largest-even-sum/)

## 思路

升序排序，先贪心选取最大的 `k` 个数。若和为偶数直接返回；若为奇数，则只可能通过一次替换变成偶数：

- 去掉这 `k` 个数中最小的奇数，换入剩余数中最大的偶数；
- 或去掉最小的偶数，换入最大的奇数。

两种方案取较大值；都不存在则返回 `-1`。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
