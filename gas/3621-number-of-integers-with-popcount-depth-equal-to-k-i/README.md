# 3621. Number of Integers With Popcount-Depth Equal to K I（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-integers-with-popcount-depth-equal-to-k-i/)

## 思路

定义 `popcount(x)` 为二进制中 1 的个数，`p0=x`、`p(i+1)=popcount(pi)`，popcount-depth 是首次得到 1 的步数。因此：

```
depth(1) = 0
depth(x) = 1 + depth(popcount(x))    (x > 1)
```

对 `x > 1`，深度只由 `popcount(x)` 决定，而 `popcount(x) <= 63`。于是：

1. 预先算好 `1..63` 的 depth；
2. 枚举 `c`，若 `1 + depth(c) == k`，统计 `[1,n]` 中 popcount 恰为 `c` 的整数个数；
3. 统计时从高位到低位做组合计数：遇到 `n` 的 1 位，就累加该位取 0、剩余低位选出所需个数的方案数 `C[剩余位数][还需要的 1 个数]`。

注意 `x=1` 被归入 popcount 为 1 的那一类，但它的 depth 是 0，所以 `k == 1` 时要减去它。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(64² + 64²)（组合表 + 按位统计）
- 空间：O(64²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
