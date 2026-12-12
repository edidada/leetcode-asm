# 1040. Moving Stones Until Consecutive II（GAS 版）

[LeetCode](https://leetcode.com/problems/moving-stones-until-consecutive-ii/)

## 思路

排序后分两步：

- **最大步数**：每次把最外侧的一颗石头挪到紧邻的位置，收益是 `max(a[n-1]-a[1], a[n-2]-a[0]) - (n-2)`。
- **最小步数**：等价于找一个跨度小于 `n` 的窗口，里面石头最多；缺口数 `n - 窗口内石头数` 就是需要挪进来的石头数。

滑动窗口的右端点只增不减，整体线性。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)（排序）
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。