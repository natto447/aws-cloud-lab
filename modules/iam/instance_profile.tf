resource "aws_iam_instance_profile" "ec2_profile" {

  name = "ec2-cloud-laboratorio"

  role = aws_iam_role.ec2_role.name
}