#
# Cookbook:: imagery
# Recipe:: botswana_topo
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

include_recipe "imagery"

imagery_site "botswana-topo.openstreetmap.org.za" do
  title "OpenStreetMap - Botswana - Topographic Series"
  aliases ["botswana-topo.osm.org.za"]
  bbox [[-26.9073790, 19.9995350], [-17.7808090, 29.3683110]]
end

imagery_layer "bw_topo_50k" do
  site "botswana-topo.openstreetmap.org.za"
  title "Botswana Topo 50k"
  projection "EPSG:4326"
  source "/store/imagery/bw/50k-topo/combined.vrt"
  copyright "Surveyor-General, Botswana"
  default_layer true
  revision 2
end
