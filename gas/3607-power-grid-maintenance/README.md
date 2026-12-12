# 3607. Power Grid Maintenance（GAS 版）

[LeetCode](https://leetcode.com/problems/power-grid-maintenance/)

## 思路

电网的连通关系不会因为电站下线而改变，先用并查集把每个电站归入一个连通分量。

查询只有“下线”这一类修改操作，因此可以离线倒序处理：

- 先执行所有 `[2, x]`，得到全部查询结束后的在线状态；
- 倒序扫描查询：遇到 `[2, x]` 就把 `x` 重新上线，并更新所在分量的最小编号；遇到 `[1, x]`，若 `x` 在线答案就是 `x`，否则取所在分量的最小在线编号（没有则为 -1）。

倒序时每个分量只会加入结点，维护最小在线编号只需取 min。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((c + E + Q) α(c))
- 空间：O(c + Q)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
