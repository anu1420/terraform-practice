resource "aws_iam_user" "myuser" {
  name = "terraform-user"
}
resource "aws_iam_user_policy_attachment" "admin" {
  user = aws_iam_user.myuser.name

  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
