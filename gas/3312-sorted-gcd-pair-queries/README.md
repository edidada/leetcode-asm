# 3312. Sorted GCD Pair Queries（GAS 版）

[LeetCode](https://leetcode.com/problems/sorted-gcd-pair-queries/)

## 思路

先统计每个 `d` 的倍数个数 `cnt[d]`。从大到小计算 gcd 恰为 `d` 的数对数：

```
exact[d] = C(cnt[d], 2) - sum(exact[k * d]), k >= 2
```

再对 `exact` 做前缀和，每个查询在前缀和上二分，找到第一个前缀和大于查询值的
`d` 即为答案。所有数组都是静态缓冲区，并在函数入口清空。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(V log V + q log V)，V 为值域
- 空间：O(V + q)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
