# 3273. Minimum Amount of Damage Dealt to Bob（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-amount-of-damage-dealt-to-bob/)

## 思路

敌人 i 需要 `ceil(health[i] / power)` 次攻击。若先打 i 再打 j，代价差为
`t_i*d_j - t_j*d_i`，因此按 `t/d` 升序击杀最优。比较时用 64 位交叉相乘
避免浮点。排序后按顺序模拟：每次造成 `t * 剩余总伤害`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
