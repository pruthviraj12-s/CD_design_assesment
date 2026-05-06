#include<stdio.h>
#include<stdlib.h>
#include<string.h>
#include "ast.h"

ASTNode* createNode(char val[])
{
    ASTNode *node = (ASTNode*)malloc(sizeof(ASTNode));

    strcpy(node->value, val);

    node->left = NULL;
    node->right = NULL;

    return node;
}