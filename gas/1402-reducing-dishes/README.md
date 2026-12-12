# 1402. Reducing Dishes（GAS 版）

[LeetCode](https://leetcode.com/problems/reducing-dishes/)

## 思路

把菜按满意度升序排好。若最终只取末尾 `k` 道菜，最优顺序一定是这些菜本身升序（大的乘更大的系数）。

于是从最大端往左扫，维护：

- `s`：当前已选菜（后缀）的满意度之和；
- `acc`：这些菜按 1..k 计权的总分，`acc += s` 递推；
- 答案取 `acc` 的历史最大值（允许一道菜都不做，答案为 0）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
