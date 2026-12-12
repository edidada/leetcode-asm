# 996. Number of Squareful Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-squareful-arrays/)

## 思路

先排序，便于跳过重复数字。预处理邻接表：`adj[i][j]` 表示两个下标之和是否为完全平方数。然后回溯枚举排列，每层选中一个未用且与上一个元素相邻合法的位置；同一层遇到与前一位置数值相同且前一个还没用过的元素就跳过，这样相同数字只会产生一份排列。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n! ) 最坏，实际被平方约束剪枝
- 空间：O(n^2)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。