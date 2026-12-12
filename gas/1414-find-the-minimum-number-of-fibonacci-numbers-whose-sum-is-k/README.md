# 1414. Find the Minimum Number of Fibonacci Numbers Whose Sum Is K（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-minimum-number-of-fibonacci-numbers-whose-sum-is-k/)

## 思路

斐波那契数列（允许重复使用）满足「任取不超过 `k` 的最大斐波那契数，贪心一定最优」。

1. 从小到大生成所有不超过 `k` 的斐波那契数；
2. 从最大的开始，能减就减，计数加一；
3. `k` 归零时计数即为答案。

直观理解：`F(n) > F(n-1) + F(n-2) + ...` 的「最大面额」性质使贪心不会比换更小面额更差。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log k)
- 空间：O(log k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
