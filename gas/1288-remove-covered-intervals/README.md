# 1288. Remove Covered Intervals（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-covered-intervals/)

## 思路

若区间 `[a,b]` 被 `[c,d]` 覆盖，则 `c <= a` 且 `b <= d`。把区间按「起点升序、终点降序」排序后，被覆盖的区间一定排在覆盖它的区间之后。

于是只需一次线性扫描：维护此前出现过的最右终点 `maxEnd`，当前区间的终点大于 `maxEnd` 时说明它没被覆盖，计数加一并更新 `maxEnd`。

排序用插入排序实现（`intervalsSize <= 1000`）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)（插入排序），扫描 O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
