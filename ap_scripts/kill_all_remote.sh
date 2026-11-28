#/bin/sh

echo "killing all remote applications related to basestation work ..."

ps | awk '/socat-mipsel32-static-debian-sqeeze/{system("kill -9 " $1)}' 
ps | awk '/zk_ap/{system("kill -9 " $1)}'
ps | awk '/mqtt_client/{system("kill -9 " $1)}'

rm /dev/ttyUSB*
rm /dev/ttyDEV*

echo "1-2" | tee /sys/bus/usb/drivers/usb/unbind
echo "1-2" | tee /sys/bus/usb/drivers/usb/bind

