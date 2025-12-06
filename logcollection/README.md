ansible-playbook -i /opt/ansiblescripts_live/servers/allseries.txt latest_filebeat_install.yaml --extra-vars "target=Series29 series=Series29"
ansible-playbook -i /opt/ansiblescripts_live/servers/dedicated.txt latest_filebeat_install.yaml --extra-vars "target=stussycs series=DediServers"
