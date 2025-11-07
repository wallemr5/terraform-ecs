resource "alicloud_vpc" "y2508vpc-1" {
  vpc_name   = "y2508-vpc-1"
  cidr_block = "172.16.0.0/12" 
}


resource "alicloud_vswitch" "y2508vswitch-1" {
  vswitch_name = "y2508-vswitch-1"
  cidr_block   = "172.16.0.0/21"
  vpc_id       = alicloud_vpc.y2508vpc-1.id
  zone_id      = "cn-shanghai-a"
}

resource "alicloud_security_group" "y2508_sc_1" {
  security_group_name = "y2508_sc_1"
  description = "Allow 22, 80, 3306 inbound"
  vpc_id      = alicloud_vpc.y2508vpc-1.id
}

# 22 端口（SSH）
resource "alicloud_security_group_rule" "allow_ssh" {
  type              = "ingress"
  ip_protocol       = "tcp"
  port_range        = "22/22"
  security_group_id = alicloud_security_group.y2508_sc_1.id
  cidr_ip           = "0.0.0.0/0"
  nic_type          = "intranet"
}

# 80 端口（HTTP）
resource "alicloud_security_group_rule" "allow_http" {
  type              = "ingress"
  ip_protocol       = "tcp"
  port_range        = "80/80"
  security_group_id = alicloud_security_group.y2508_sc_1.id
  cidr_ip           = "0.0.0.0/0"
  nic_type          = "intranet"
}

# 3306 端口（MySQL）
resource "alicloud_security_group_rule" "allow_mysql" {
  type              = "ingress"
  ip_protocol       = "tcp"
  port_range        = "3306/3306"
  security_group_id = alicloud_security_group.y2508_sc_1.id
  cidr_ip           = "0.0.0.0/0"
  nic_type          = "intranet"
}

# 放行所有出站（默认允许）
resource "alicloud_security_group_rule" "allow_all_egress" {
  type              = "egress"
  ip_protocol       = "-1"
  port_range        = "-1/-1"
  security_group_id = alicloud_security_group.y2508_sc_1.id
  cidr_ip           = "0.0.0.0/0"
  nic_type          = "intranet"
}
