# 3245. Alternating Groups III（GAS 版）

[LeetCode](https://leetcode.com/problems/alternating-groups-iii/)

## 思路

`colors` 只有 0/1。定义环形差分 `e[i] = colors[i] ^ colors[(i+1) % n]`，
`e[i] = 1` 表示相邻元素不同。一个长度为 `k` 的交替组恰好对应
`e` 上长度为 `k-1` 的连续全 1 窗口。

维护极长全 1 段的长度分布：

- `cnt[len]`：长度为 `len` 的段数；
- `sum[len]`：这些段的长度之和。

查询长度 `L = k-1` 时，所有长度 `R >= L` 的段贡献为
`sum(R) - (L-1) * cnt(R)`。由于数组是环形的，首段和尾段需要先扣除，
再把它们合并后的段加回去；全部为 1 时单独处理。

更新一个颜色只影响两条边。用另一棵 Fenwick 树维护 0 的位置，
即可 O(log n) 找到被影响的段边界，局部拆分/合并段。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + q) log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
