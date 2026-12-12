# 4127. Maximum Billboard Revenue（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-billboard-revenue/)

## 思路

先算两遍线性 DP：f[i] 表示前 i+1 座城市只建普通广告牌的最大收益，g[i] 表示从 i 往后的对称结果，合法前驱/后继用单调双指针定位。再枚举数字广告牌所在城市 i，收益为 boost * revenue[i] + f[p2] + g[q2]（左右两侧广告牌需与 i 至少相距 2*gap），与「全部普通广告牌」取最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 `.section .note.GNU-stack,",@progbits` 标记栈不可执行。
- `.bss` 里用 `.zero` 预留 long long 数组（100000 * 8 字节）；数组下标统一 `movslq` 扩展到 64 位；AT&T 的 `cmp` 是「源, 目的」，因此 `cmpl %ecx, (%rbx,%rsi,4)` 后的 `jg` 表示内存值更大。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
