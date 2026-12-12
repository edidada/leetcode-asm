# 1203. Sort Items by Groups Respecting Dependencies（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-items-by-groups-respecting-dependencies/)

## 思路

两层图 + 两次拓扑排序：

1. `group[i] == -1` 的项目各自单独成组（组号从 `m` 开始续编）。
2. 对第 `i` 个项目及它所有前置 `b`：
   - 若 `group[b] == group[i]`，加项目级边 `b → i`；
   - 否则加组级边 `group[b] → group[i]`（跨组的先后关系只能靠组顺序满足）。
3. 先对组做 Kahn 拓扑排序。若组有环 → 无解，返回空数组。
4. 按组的拓扑顺序，对每个组内部的项目再做一次 Kahn（只用组内的边），依次追加到答案。若某组排不完 → 组内有环，返回空数组。

所有邻接表用「度数前缀和 + 邻接数组（CSR）」实现。静态数组以 `n ≤ 30000`、边数 `≤ 3e5` 为上限。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + E)
- 空间：O(n + E)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。