# 3609. Minimum Moves to Reach Target in Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-reach-target-in-grid/)

## 思路

正向每一步令 `m = max(x, y)`，把 `x` 或 `y` 增加 `m`。从终点反向推导：

- 若 `tx > ty`，最后一步一定增加的是 `x`：
  - `tx < 2*ty` 时，只能减去 `ty`；
  - `tx >= 2*ty` 时，只能是翻倍，要求 `tx` 为偶数并除以 2。
- `ty > tx` 时对称。
- `tx == ty` 且尚未到达起点时，只能来自 `(0, ty)` 或 `(tx, 0)`。

每一步反向状态唯一，因此按此贪心走到起点即可，步数最少；中途越界或奇偶性不合法则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log(max(tx, ty)))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
