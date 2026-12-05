#ifndef LEETCODE_ASM_H
#define LEETCODE_ASM_H

#include <stdbool.h>
#include <stdint.h>

struct ListNode {
    int val;
    struct ListNode *next;
};

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

/* 1. Two Sum */
int *twoSum(int *nums, int numsSize, int target, int *returnSize);

/* 7. Reverse Integer */
int reverse(int x);

/* 9. Palindrome Number */
bool isPalindrome(int x);

/* 13. Roman to Integer */
int romanToInt(char *s);

/* 14. Longest Common Prefix */
char *longestCommonPrefix(char **strs, int strsSize);

/* 20. Valid Parentheses */
bool isValid(char *s);

/* 21. Merge Two Sorted Lists */
struct ListNode *mergeTwoLists(struct ListNode *list1, struct ListNode *list2);

/* 26. Remove Duplicates from Sorted Array */
int removeDuplicates(int *nums, int numsSize);

/* 53. Maximum Subarray */
int maxSubArray(int *nums, int numsSize);

/* 66. Plus One */
int *plusOne(int *digits, int digitsSize, int *returnSize);

/* 70. Climbing Stairs */
int climbStairs(int n);

/* 88. Merge Sorted Array */
void merge(int *nums1, int m, int *nums2, int n);

/* 104. Maximum Depth of Binary Tree */
int maxDepth(struct TreeNode *root);

/* 125. Valid Palindrome (renamed in C to avoid clashing with #9) */
bool isPalindromeString(char *s);

/* 136. Single Number */
int singleNumber(int *nums, int numsSize);

/* 190. Reverse Bits */
uint32_t reverseBits(uint32_t n);

/* 191. Number of 1 Bits */
int hammingWeight(uint32_t n);

/* 198. House Robber */
int rob(int *nums, int numsSize);

/* 206. Reverse Linked List */
struct ListNode *reverseList(struct ListNode *head);

/* 283. Move Zeroes */
void moveZeroes(int *nums, int numsSize);

/* 344. Reverse String */
void reverseString(char *s, int sSize);

/* 704. Binary Search */
int search(int *nums, int numsSize, int target);

/* 912. Sort an Array */
int *sortArray(int *nums, int numsSize, int *returnSize);

#endif
