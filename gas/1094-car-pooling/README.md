# 1094. Car Pooling（GAS 版）

[LeetCode](https://leetcode.com/problems/car-pooling/)

## 思路

站点编号只有 0 到 1000，用差分数组处理区间加法：

- 对每个行程 `[num, from, to]`：`diff[from] += num`，`diff[to] -= num`（`to` 处乘客已经下车）；
- 前缀和还原每个站点车上的人数；
- 任意站点人数超过 `capacity` 就返回 `false`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 1000)
- 空间：O(1000)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。