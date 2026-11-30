set -e
SS() { ssh -o ControlPath=/root/.ssh/cm-kvm1 x "ssh -q -p 3922 -i /root/.ssh/id_rsa.cloud -o StrictHostKeyChecking=no root@169.254.35.16 '$1'"; }
mkdir -p /root/offcommon && cd /root/offcommon
[ -f cloudstack-common_4.22.1.1_all.deb ] || apt-get download -q cloudstack-common=4.22.1.1
rm -rf x off && dpkg-deb -x cloudstack-common_4.22.1.1_all.deb x && mkdir off && python3 -m zipfile -e x/usr/share/cloudstack-common/vms/agent.zip off
SS "ls /usr/local/cloud/systemvm/" | grep '\.jar$' | sort > mine.txt
ls off | grep '\.jar$' | sort > official.txt
comm -13 mine.txt official.txt > missing.txt
echo "missing jars: $(wc -l < missing.txt)"; head -5 missing.txt
(cd off && tar cf - $(cat ../missing.txt)) | ssh -o ControlPath=/root/.ssh/cm-kvm1 x "ssh -q -p 3922 -i /root/.ssh/id_rsa.cloud -o StrictHostKeyChecking=no root@169.254.35.16 'tar xf - -C /usr/local/cloud/systemvm && systemctl restart cloud && sleep 20 && systemctl is-active cloud'"
