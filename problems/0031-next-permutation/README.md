# 31. Next Permutation

[LeetCode](https://leetcode.com/problems/next-permutation/)

## 思路

原地三步：

1. 从右往左找第一个满足 `nums[i] < nums[i+1]` 的下标 `i`；找不到说明整体非升序（已是最大排列），直接把整个数组反转。
2. 再从右往左找第一个 `nums[j] > nums[i]`（因为 `i` 右侧是降序的，这样的 `j` 一定存在），交换 `i` 与 `j`。
3. 反转 `i+1` 到末尾这段（升序化），得到的就是下一个排列。

全程只用下标运算，不需要额外空间。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（含 300 组随机用例与多重集合全排列暴力对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
