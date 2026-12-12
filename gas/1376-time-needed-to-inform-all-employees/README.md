# 1376. Time Needed to Inform All Employees（GAS 版）

[LeetCode](https://leetcode.com/problems/time-needed-to-inform-all-employees/)

## 思路

`manager[i]` 定义了一棵以 `headID` 为根的有向树。信息从根往下流，某个人收到信息的时间 = 父节点收到的时间 + 父节点的 `informTime`。

用 children 邻接表 + BFS 自顶向下推进，过程中记录最大到达时间即为总耗时。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
