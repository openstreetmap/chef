default[:vectortile][:database][:cluster] = "18/main"
default[:vectortile][:database][:postgis] = "3"
default[:vectortile][:database][:nodes_store] = :flat
default[:vectortile][:serve][:threads] = node.cpu_cores
default[:vectortile][:serve][:mode] = :live
default[:vectortile][:replication][:url] = "https://osm-planet-eu-central-1.s3.dualstack.eu-central-1.amazonaws.com/planet/replication/minute"
default[:vectortile][:replication][:enabled] = true
default[:vectortile][:replication][:tileupdate] = true
default[:vectortile][:replication][:threads] = [0.5 * node.cpu_cores, 2].max.ceil
default[:vectortile][:rerender][:lowzoom][:enabled] = true
default[:vectortile][:rerender][:lowzoom][:threads] = [0.2 * node.cpu_cores, 2].max.ceil
default[:vectortile][:rerender][:lowzoom][:maxzoom] = 9
default[:vectortile][:ocean][:enabled] = true
default[:vectortile][:ocean][:threads] = [0.2 * node.cpu_cores, 2].max.ceil
default[:vectortile][:ocean][:tileupdate] = true

default[:vectortile][:tilekiln][:version] = "0.8.5"
default[:vectortile][:spirit][:version] = "9810f78adb390c352e1659f010db2e262a8f07bf"
default[:vectortile][:themepark][:version] = "d2c67efb591b68e086c1938a2fda23b2adcf3e57"

default[:postgresql][:versions] |= [node[:vectortile][:database][:cluster].split("/").first]
default[:postgresql][:monitor_database] = "tiles"
# As an absolute worst case, the server might have the serving, update, and a manual generation process going on.
# Each of these connects to two databases, then we add more connections so 20% are unused and we're
# not tripping alarms.
default[:postgresql][:settings][:defaults][:max_connections] = (node.cpu_cores * 8 + 20).to_s
