# 1383. Maximum Performance of a Team（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-performance-of-a-team/)

## 思路

团队的 performance 是 `sum(speed) * min(efficiency)`，瓶颈在效率最小的那个人。

按效率从大到小排序后依次枚举「当前效率就是团队里最小的效率」：

1. 维护一个容量为 `k` 的小根堆，存已选中的速度；
2. 每加一个人，若堆已满且堆顶速度比它小，就把堆顶换掉；
3. 用「堆内速度之和 × 当前效率」更新答案。

因为效率是递减处理的，所以当前效率一定就是团队的最小效率，堆里的速度则可以任取最大的 `k` 个——两者相乘就是这一步的最优解。

结果对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log k)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
