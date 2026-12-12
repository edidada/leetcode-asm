# 1402. Reducing Dishes

[LeetCode](https://leetcode.com/problems/reducing-dishes/)

## 思路

把菜按满意度升序排好。若最终只取末尾 `k` 道菜，最优顺序一定是这些菜本身升序（大的乘更大的系数）。

于是从最大端往左扫，维护：

- `s`：当前已选菜（后缀）的满意度之和；
- `acc`：这些菜按 1..k 计权的总分，`acc += s` 递推；
- 答案取 `acc` 的历史最大值（允许一道菜都不做，答案为 0）。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
