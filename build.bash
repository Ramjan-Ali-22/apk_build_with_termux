set -e
echo
echo please wait ....
echo "[##**************************]"

mkdir apk
echo "[####************************]"
mkdir build
echo "[######**********************]"
cd cmd/
echo "[########********************]"

bash corsc.bash
echo "[##########******************]"
bash coapk.bash
echo "[############****************]"

cd ..
echo "[##############**************]"
mkdir -p build/classes
echo "[################************]"
cd cmd/

echo "[##################**********]"
bash coclass.bash
echo "[####################********]"
bash d8.bash
echo "[######################******]"
bash dexadd.bash
echo "[########################****]"
bash apkalign.bash
echo "[##########################**]"
bash signapk.bash
echo "[############################]"

echo apk build successfuls 😎😎😎