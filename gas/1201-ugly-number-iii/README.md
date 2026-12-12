# 1201. Ugly Number III（GAS 版）

[LeetCode](https://leetcode.com/problems/ugly-number-iii/)

## 思路

定义 `count(x)` 为 `[1, x]` 中能被 `a`、`b` 或 `c` 整除的数的个数，用容斥原理：

```
count(x) = x/a + x/b + x/c
         - x/lcm(a,b) - x/lcm(a,c) - x/lcm(b,c)
         + x/lcm(a,b,c)
```

`count(x)` 单调不减，于是二分最小的 `x` 使 `count(x) >= n`，上界取 `min(a,b,c) * n`。

三个数的最小公倍数可达 `1e27`，超出 64 位；上界只有 `1e18`，所以溢出时这一项对 `count` 必然贡献 0，用一个标志位跳过即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log(min(a,b,c)·n))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。