# 1240. Tiling a Rectangle with the Fewest Squares（GAS 版）

[LeetCode](https://leetcode.com/problems/tiling-a-rectangle-with-the-fewest-squares/)

## 思路

始终从「最矮的那一列」入手：任何铺法中，这一列的最低空格必须由某个左上角贴在此处的方块覆盖。

因此 DFS 状态就是各列已填高度（列数取较短边，≤ 13）。每一步枚举以该格为左下角的方块大小 `s`（要求 `s` 列高度都相同、且不超过矩形边界），抬高这 `s` 列后递归，回溯时恢复。

全局维护最优解，`cur >= best` 时直接剪枝。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：指数级，但 13×13 以内剪枝后很快
- 空间：O(m)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
