# 4128. Weighted Range Sum Queries（GAS 版）

[LeetCode](https://leetcode.com/problems/weighted-range-sum-queries/)

## 思路

加权和可以拆成两个前缀和之差：sum_{i=l..r} (i-l+1)*nums[i] = sum (i+1)*nums[i] - l * sum nums[i]。用两棵 1 基下标的树状数组分别维护 nums[i] 与 (i+1)*nums[i]，单点修改与前缀查询都是 O(log n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 `.section .note.GNU-stack,",@progbits` 标记栈不可执行。
- lowbit 用 `movl %esi,%edx; negl %edx; andl %esi,%edx` 计算；查询参数与中间结果放在 `%rsp` 的固定槽位，避免被局部函数的调用破坏。

## 复杂度

- 时间：O((n + q) log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
