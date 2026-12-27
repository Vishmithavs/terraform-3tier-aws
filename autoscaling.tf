resource "aws_autoscaling_group" "web_asg" {
  name             = "three-tier-web-asg"
  min_size         = 1
  max_size         = 2
  desired_capacity = 2
  vpc_zone_identifier = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]

  target_group_arns = [
    aws_lb_target_group.web_tg.arn
  ]

  launch_template {
    id      = aws_launch_template.web_template.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "Three-Tier-Web-ASG"
    propagate_at_launch = true
  }
}