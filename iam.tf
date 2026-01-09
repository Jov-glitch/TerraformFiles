resource "aws_iam_group" "sysadmins" {
  name = "sysadmins-group"
}

resource "aws_iam_user" "jefe" {
  name = "admin-user"
}

resource "aws_iam_user_group_membership" "jefe_sysadmin" {
  user   = aws_iam_user.jefe.name
  groups = [aws_iam_group.sysadmins.name]
}

resource "aws_iam_policy" "permisos_ec2" {
  name        = "ec2-full-control"
  description = "Permite control total sobre EC2"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "ec2:*"
        Resource = "*"
      },
    ]
  })
}

resource "aws_iam_group_policy_attachment" "attach_ec2" {
  group      = aws_iam_group.sysadmins.name
  policy_arn = aws_iam_policy.permisos_ec2.arn # se usa el .arn para obtener el id completo
}
