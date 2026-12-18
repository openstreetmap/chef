#
# Cookbook:: networking
# Resource:: firewall_set
#
# Copyright:: 2026, OpenStreetMap Foundation
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

require "ipaddr"

resource_name :firewall_set
provides :firewall_set

unified_mode true

default_action :create

property :set, :kind_of => String, :name_property => true
property :members, :kind_of => Array

property :compile_time, TrueClass, :default => true

action :create do
  add_set("ip")
  add_set("ip6")
end

action_class do
  def add_set(ip)
    set = "#{ip}-#{new_resource.set}-addresses"

    node.default[:networking][:firewall][:sets] << {
      :name => set, :type => set_type(ip), :flags => %w[interval],
      :elements => addresses(new_resource.members, ip)
    }
  end

  def addresses(addresses, ip)
    Array(addresses).map do |address|
      if ip == "ip" && IPAddr.new(address.to_s).ipv4?
        address
      elsif ip == "ip6" && IPAddr.new(address.to_s).ipv6?
        address
      end
    end.compact
  end

  def set_type(ip)
    case ip
    when "ip" then "ipv4_addr"
    when "ip6" then "ipv6_addr"
    end
  end
end
