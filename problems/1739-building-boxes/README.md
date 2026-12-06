# 1739. Building Boxes

[LeetCode](https://leetcode.com/problems/building-boxes/)

## 思路

最优结构可以按“三角层”从下往上填充。第 `i` 个完整层需要 `i*(i+1)/2` 个盒子，并使接触地面的盒子数增加 `i`。

1. 不断放入完整层，直到剩余盒子不足以再放满下一层；
2. 剩余的盒子放入下一层，按 `1, 2, 3, ...` 个一组补齐，每放一组地面接触数加 1。

这样能在使用全部盒子的前提下最小化接触地面的盒子数。

## 复杂度

- 时间：O(n^(1/3) + √n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
