# 3488. Closest Equal Element Queries（GAS 版）

[LeetCode](https://leetcode.com/problems/closest-equal-element-queries/)

## 思路

把数组下标按 `(nums[i], i)` 排序。相同值的下标在排序后形成连续块，且块内下标递增。

对每个查询 `q`：

1. 用两次二分找到值 `nums[q]` 对应的下标块 `[lo, hi)`；
2. 在块内二分找到 `q` 的位置；
3. 取环形意义下的前一个和后一个同值下标，比较 `(q-prev+n)%n` 与 `(next-q+n)%n`；
4. 块大小为 1 时答案为 `-1`。

排序使用自底向上归并排序，避免递归和 libc 调用。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + q) log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
