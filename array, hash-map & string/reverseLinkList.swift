// Reverse Linked List (LeetCode 206) - leetcode.com/problems/reverse-linked-list
// Approach: iterative. Use three pointers: previousNode, currentNode, and nextNode.
// Save the next node before changing the current node's pointer. Reverse the current node's direction to point to previousNode, then move both pointers forward. Repeat until currentNode becomes nil. Return previousNode as the new head of the reversed list.
// Time: O(n), one pass through the linked list.
// Space: O(1), only three pointers, reversing the list in place.

//Input: head = [1,2,3,4,5]
//Output: [5,4,3,2,1]

/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public var val: Int
 *     public var next: ListNode?
 *     public init() { self.val = 0; self.next = nil; }
 *     public init(_ val: Int) { self.val = val; self.next = nil; }
 *     public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
 * }
 */
class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        var previousNode: ListNode? = nil;
        var currentNode = head;
       
        while currentNode != nil {
            let nextNode = currentNode?.next

            currentNode?.next = previousNode

            previousNode = currentNode
            currentNode = nextNode

        }
        return previousNode
    }
}
