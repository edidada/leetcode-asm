# 3659. Partition Array Into K-Distinct Groups（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-into-k-distinct-groups/)

## 思路

把 `n` 个元素分成若干组，每组恰好 `k` 个互不相同的元素，因此组数固定为 `groups = n / k`。

- 若 `n % k != 0`，一定无法整分；
- 同一个值在每一组里最多出现一次，所以它的出现次数不能超过 `groups`。

于是只需统计频次并检查 `max(freq) <= n / k`。统计完把用到的下标清零，方便多次调用。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(max(nums))

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
