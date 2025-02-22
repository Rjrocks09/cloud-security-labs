provider "aws" {
  region = "us-east-1"  # Set your desired AWS region
}

# AWS SageMaker Resources

# Create a custom AWS managed policy for SageMaker group
resource "aws_iam_policy" "sagemaker_group_policy" {
  name        = "Sagemaker-group-policy"
  description = "Custom policy for SageMaker group"

 policy = jsonencode({
  Version = "2012-10-17"
  Statement = [
    {
      Effect = "Allow"
      Action = [
        "sagemaker:List*",
        "sagemaker:Describe*",
        "lambda:ListFunctions"
      ]
      Resource = "*"
    }
  ]
})
}

resource "aws_iam_group" "sagemaker_users" {
  name = "Sagemaker-users"
}

resource "aws_iam_user" "kachra-seth" {
  name = "kachra-seth"
}

resource "aws_iam_user" "tiwari-seth" {
  name = "tiwari-seth"
}

resource "aws_iam_user_group_membership" "kachra-seth_membership" {
  user   = aws_iam_user.kachra-seth.name
  groups = [aws_iam_group.sagemaker_users.name]
}

resource "aws_iam_user_group_membership" "tiwari-seth_membership" {
  user   = aws_iam_user.tiwari-seth.name
  groups = [aws_iam_group.sagemaker_users.name]
}

# Attach the custom policy to the SageMaker-users group
resource "aws_iam_group_policy_attachment" "sagemaker_group_attachment" {
  group      = aws_iam_group.sagemaker_users.name
  policy_arn = aws_iam_policy.sagemaker_group_policy.arn
}

# Custom SQS Resources

resource "aws_iam_policy" "sqs_group_policy" {
  name        = "sqs-group-policy"
  description = "Custom policy for SQS group"

  policy = jsonencode({
  Version = "2012-10-17",
  Statement = [
    {
      Effect   = "Allow",
      Action   = [
        "s3:Get*",
        "s3:List*",
      ],
      Resource = [
        "arn:aws:s3:::*",
        "arn:aws:s3:::*/*",
      ],
    },
    {
      Effect   = "Allow",
      Action   = [
        "iam:PutGroupPolicy",
        "sqs:ListQueues",
        "sqs:ReceiveMessage",
      ],
      Resource = "*",
    },
  ],
}) 
}

resource "aws_iam_group" "sqs_users" {
  name = "sqs-users"
}

resource "aws_iam_group_policy_attachment" "sqs_group_attachment" {
  group      = aws_iam_group.sqs_users.name
  policy_arn = aws_iam_policy.sqs_group_policy.arn
}

resource "aws_iam_user" "shyam" {  
  name = "shyam"
}

resource "aws_iam_user" "babu-rao" {  
  name = "babu-rao"
}

resource "aws_iam_user_group_membership" "shyam_membership" {
  user   = aws_iam_user.shyam.name
  groups = [aws_iam_group.sqs_users.name]
}

resource "aws_iam_user_group_membership" "babu-rao_membership" {
  user   = aws_iam_user.babu-rao.name
  groups = [aws_iam_group.sqs_users.name]
}

resource "aws_iam_user" "raju" {
  name = "raju"
}

resource "aws_iam_policy" "raju_user_policy" {
  name        = "raju-user-policy"
  description = "Policy for raju user"
  
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect   = "Allow",
        Action   = [
          "iam:ListAttachedUserPolicies",
          "iam:GetPolicy",
          "iam:GetPolicyVersion",
          "iam:ListAttachedGroupPolicies",
          "iam:ListGroups",
          "iam:AddUserToGroup",
          "iam:GetGroupPolicy",
          "iam:GetGroup",
        ],
        Resource = "*",
      },
    ],
  })
}

resource "aws_iam_user_policy_attachment" "raju_attachment" {
  user       = aws_iam_user.raju.name
  policy_arn = aws_iam_policy.raju_user_policy.arn
}

resource "aws_iam_access_key" "raju_access_keys" {
  user = aws_iam_user.raju.name
}

output "raju_access_keys" {
  value = {
    UserName  = aws_iam_user.raju.name,
    AccessKey = aws_iam_access_key.raju_access_keys.id,
    SecretKey = aws_iam_access_key.raju_access_keys.secret,
    arn       = aws_iam_user.raju.arn,
  }
  sensitive = true
}
