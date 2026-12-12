# 3257. Maximum Value Sum by Placing Three Rooks II（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-sum-by-placing-three-rooks-ii/)

## 思路

与 3256 相同的结论：最优解中的每个格子一定是所在行的前 3 大，
也一定是所在列的前 3 大。因此只保留“行前 3”与“列前 3”的交集，
再取其中值最大的 9 个候选。

枚举候选三元组，检查三行、三列互不相同，更新最大值。该方法在
`m, n <= 500` 时仍然只需 O(m * n) 的预处理时间。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n + 9^3)
- 空间：O(m + n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
