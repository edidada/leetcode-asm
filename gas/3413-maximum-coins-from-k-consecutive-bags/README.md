# 3413. Maximum Coins From K Consecutive Bags（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-coins-from-k-consecutive-bags/)

## 思路

设长度为 `k` 的窗口起点为 `x`，总收益为

```
F(x) = Σ rate_i * max(0, min(r_i, x+k-1) - max(l_i, x) + 1)
```

每一项都是关于 `x` 的分段线性函数，转折点只出现在 `x = l_i` 或
`x = r_i - k + 1` 处，因此最大值一定能在某个转折点取得。

枚举全部 `2n` 个候选起点，对每个候选线性扫描所有区间累加重叠部分，取最大
收益。收益用 64 位整数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
