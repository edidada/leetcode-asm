# 3255. Find the Power of K-Size Subarrays II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-power-of-k-size-subarrays-ii/)

## 思路

预处理 `run[i]`：以位置 `i` 结尾的“连续 +1”段长度。

- 若 `i > 0` 且 `nums[i] == nums[i-1] + 1`，则
  `run[i] = run[i-1] + 1`；
- 否则 `run[i] = 1`。

对于窗口起点 `s`，只需检查 `run[s+k-1] >= k`：

- 成立时窗口严格连续递增，power 为 `nums[s+k-1]`；
- 否则为 `-1`。

每个窗口 O(1)，总复杂度 O(n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
