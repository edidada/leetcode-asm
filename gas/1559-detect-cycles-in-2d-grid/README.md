# 1559. Detect Cycles in 2D Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/detect-cycles-in-2d-grid/)

## 思路

把每个格子看成一个点，若两个上下/左右相邻格子字符相同就连一条边。这个问题等价于判断这个图里是否有环，用并查集即可：

- 逐格扫描，对右侧、下侧的同类邻居做 `union`；
- 如果两个端点已经在同一集合，说明这条边闭合出一个环。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn α(mn))
- 空间：O(mn)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
