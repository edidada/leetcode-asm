# 3256. Maximum Value Sum by Placing Three Rooks I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-sum-by-placing-three-rooks-i/)

## 思路

要放 3 个互不攻击的车，即选 3 个两两不同行、不同列的格子使和最大。

关键剪枝：

- 最优解中的每个格子，一定是它所在行的前 3 大（否则同一行可换一个
  未被其他两列占用的更大值）；
- 同理，它也一定是所在列的前 3 大。

因此只需收集“行前 3”与“列前 3”的交集，再取其中值最大的 9 个候选，
枚举所有候选三元组，检查行列互不相同并更新最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n + 9^3)
- 空间：O(m + n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
