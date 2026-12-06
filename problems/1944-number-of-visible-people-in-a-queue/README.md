# 1944. Number of Visible People in a Queue

[LeetCode](https://leetcode.com/problems/number-of-visible-people-in-a-queue/)

## 思路

从右向左扫描，维护一个单调递减的栈（存身高）：

- 当前人能看到所有被它弹出栈的较矮者；
- 弹出结束后若栈非空，还能看到挡在前面的第一个不矮于它的人。

把每人的可见人数写入静态结果数组，最后返回。栈中元素单调递减，因此每个人最多进出栈一次。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
