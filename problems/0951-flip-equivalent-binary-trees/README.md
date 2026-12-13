# 951. Flip Equivalent Binary Trees

[LeetCode](https://leetcode.com/problems/flip-equivalent-binary-trees/)

## 思路

递归判定：两个指针都为空则等价，只有一个为空则不等价，根值必须相同。之后要么「左对左、右对右」都等价，要么「左对右、右对左」都等价。

## 复杂度

- 时间 O(min(n,m))，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
