# 1526. Minimum Number of Increments on Subarrays to Form a Target Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-increments-on-subarrays-to-form-a-target-array/)

## 思路

把目标数组看成若干"层"。答案等于高度差的正增量之和：

```
ans = target[0] + Σ max(0, target[i] - target[i-1])
```

因为上升的部分必须新开区间操作，下降的部分可以把已有区间截断，不增加代价。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
