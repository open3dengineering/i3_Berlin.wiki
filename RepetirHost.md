wget https://github.com/mono/mono/archive/mono-2-10-8.tar.gz
sudo apt-get install mono-mcs mono-gmcs

tar -xvzf mono-mono-2-10-8.tar.gz
cd mono-mono-2-10-8

wget -O serial.patch https://bugzilla.xamarin.com/attachment.cgi?id=3302&action=diff&context=patch&collapsed=&headers=1&format=raw
patch ./support/serial.c serial.patch

./autogen.sh --prefix=/usr
make
sudo make install